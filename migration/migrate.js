'use strict';

/**
 * JobsWaale: MySQL dump -> MongoDB migration
 * ============================================
 *
 * Reads the mysqldump .sql file directly (no MySQL server needed) and
 * writes the equivalent documents into MongoDB using the project's real
 * Mongoose models.
 *
 * BEHAVIOR (deliberately simple): for every legacy row, check whether a
 * matching document already exists in MongoDB. If it does, LEAVE IT ALONE
 * and skip it. If it doesn't, create it. Nothing already in the database
 * is ever modified or deleted by this script.
 *
 * USAGE
 *   cd migrate
 *   npm install
 *   cp .env.example .env      # then edit MONGO_URI / SQL_DUMP_PATH
 *   node migrate.js --dry-run # inspect output/*.json, no DB reads/writes
 *   node migrate.js           # writes only what's missing
 *
 * WHY NOT --upsert / --clear
 * An earlier version of this script supported merge-on-existing and
 * wipe-then-reload modes. Both are removed here: --clear is destructive
 * to the whole target database, and the merge logic had a real bug where
 * multi-field "uniqueness" checks (e.g. Job, Application) collapsed to
 * matching on just the first field, causing unrelated records to
 * overwrite each other. Skip-if-exists sidesteps both problems entirely
 * and is the safe default for re-running against a database that already
 * has real data in it.
 */

require('dotenv').config();
const fs = require('fs');
const path = require('path');

const SQL_DUMP_PATH = process.env.SQL_DUMP_PATH || './jobswaale_jobswaale.sql';
const MONGO_URI = process.env.MONGO_URI; // no hardcoded fallback - see .env.example
const MODELS_PATH = process.env.MODELS_PATH || '../jobswaale-backend/models';

// IMPORTANT: load mongoose from the SAME physical copy the backend's
// models use, not whatever copy `npm install` put in this migrate/
// folder. If these are two different copies of the mongoose package
// (e.g. migrate/node_modules/mongoose vs jobswaale-backend/node_modules/
// mongoose), they are two entirely separate module instances, each with
// its own connection registry. migrate.js would connect ITS copy while
// the models (compiled against the OTHER copy) would sit there waiting
// forever for a connection that never arrives — surfacing as Mongoose's
// generic "Operation `...` buffering timed out after 10000ms" error even
// though the connection genuinely succeeded. Resolving mongoose from
// inside the backend's own node_modules guarantees both sides share the
// exact same instance.
let mongoose;
try {
  mongoose = require(path.join(MODELS_PATH, '..', 'node_modules', 'mongoose'));
} catch (err) {
  mongoose = require('mongoose'); // fallback: hoisted/shared node_modules setups
}

const { parseDump } = require('./lib/parseDump');
const H = require('./lib/mapHelpers');

const DRY_RUN = process.argv.includes('--dry-run');

const OUT_DIR = path.join(__dirname, 'output');
if (!fs.existsSync(OUT_DIR)) fs.mkdirSync(OUT_DIR, { recursive: true });

function loadModel(name) {
  return require(path.join(MODELS_PATH, name));
}

function escapeRegex(s) {
  return String(s).replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
}

function emailFilter(email) {
  return { email: new RegExp(`^${escapeRegex(email)}$`, 'i') };
}

const report = {
  counts: {},   // label -> number created
  skipped: {},  // label -> number already existed, left untouched
  warnings: [],
  errors: []
};

function warn(msg) {
  report.warnings.push(msg);
  console.warn('  ! ' + msg);
}

// Used only in dry-run mode, written out to output/*.json for inspection.
const buckets = {};
// Simulates "already exists" within a single dry run (since dry run never
// actually writes, so a real Model.findOne() would never see earlier rows
// from the same run). Keyed by label + JSON of the filter.
const dryRunSeen = new Set();

/**
 * Find an existing document matching `filter`; if found, skip (leave the
 * database untouched) and return it. Otherwise create `doc` and return it.
 * `filter` must be the FULL set of fields that together identify "the
 * same record" - always combined with implicit AND via Mongo's query
 * object, so callers should pass every field needed for a safe match
 * (this is the fix for the old single-field-filter bug).
 */
function stableFilterKey(filter) {
  return JSON.stringify(filter, (key, value) => (value instanceof RegExp ? value.toString() : value));
}

async function findOrCreate(Model, filter, doc, label) {
  const filterKey = `${label}::${stableFilterKey(filter)}`;

  if (DRY_RUN) {
    if (dryRunSeen.has(filterKey)) {
      report.skipped[label] = (report.skipped[label] || 0) + 1;
      return { _id: new mongoose.Types.ObjectId(), ...doc };
    }
    dryRunSeen.add(filterKey);
    if (!buckets[label]) buckets[label] = [];
    buckets[label].push(doc);
    report.counts[label] = (report.counts[label] || 0) + 1;
    return { _id: new mongoose.Types.ObjectId(), ...doc };
  }

  try {
    const existing = await Model.findOne(filter);
    if (existing) {
      report.skipped[label] = (report.skipped[label] || 0) + 1;
      console.log(`  ⊘ ${label} already exists, skipping (${stableFilterKey(filter)})`);
      return existing;
    }
    const created = await Model.create(doc);
    report.counts[label] = (report.counts[label] || 0) + 1;
    console.log(`  + created ${label}`);
    return created;
  } catch (err) {
    report.errors.push(`Failed to create ${label} (${stableFilterKey(filter)}): ${err.message}`);
    console.error(`  ✗ Failed to create ${label}: ${err.message}`);
    return null;
  }
}

async function main() {
  if (!MONGO_URI && !DRY_RUN) {
    throw new Error('MONGO_URI is not set. Copy .env.example to .env and fill it in (no default is provided on purpose).');
  }

  console.log(`Parsing dump: ${SQL_DUMP_PATH}`);
  const dumpPath = path.resolve(__dirname, SQL_DUMP_PATH);
  const dump = parseDump(dumpPath);
  console.log(`Parsed ${Object.keys(dump).length} tables.\n`);
  console.log(`Mode: ${DRY_RUN ? 'DRY RUN (no reads/writes to MongoDB)' : 'SKIP-IF-EXISTS (only missing records are created)'}\n`);

  if (!DRY_RUN) {
    console.log(`Connecting to MongoDB: ${MONGO_URI.replace(/\/\/[^@]+@/, '//***:***@')}`);
    await mongoose.connect(MONGO_URI);
    console.log('Connected.\n');
  }

  // ---- Mongoose models (loaded from the real backend project) ----------
  const User = loadModel('User');
  const Employer = loadModel('Employer');
  const Jobseeker = loadModel('Jobseeker');
  const Job = loadModel('Job');
  const Application = loadModel('Application');
  const Country = loadModel('Country');
  const State = loadModel('State');
  const District = loadModel('District');
  const City = loadModel('City');
  const IndustryType = loadModel('IndustryType');
  const JobCategory = loadModel('JobCategory');
  const JobType = loadModel('JobType');
  const Qualification = loadModel('Qualification');
  const Plan = loadModel('Plan');
  const Page = loadModel('Page');
  const Role = loadModel('Role');

  // =========================================================================
  // STAGE 0: lookup tables from the dump, keyed by their old numeric id
  // =========================================================================
  const byId = (table) => {
    const map = {};
    (dump[table] ? dump[table].rows : []).forEach((r) => { map[r.id] = r; });
    return map;
  };
  const genderTable = byId('JWgender');
  const industryTypeRows = (dump.JWindustry_types ? dump.JWindustry_types.rows : []);
  const categoryRows = (dump.JWcategories ? dump.JWcategories.rows : []).filter((r) => !r.translation_lang || r.translation_lang === 'en');
  const adTypeRows = (dump.JWad_type ? dump.JWad_type.rows : []).filter((r) => !r.translation_lang || r.translation_lang === 'en');
  const salaryTypeRows = (dump.JWsalary_type ? dump.JWsalary_type.rows : []).filter((r) => !r.translation_lang || r.translation_lang === 'en');
  const packageRows = (dump.JWpackages ? dump.JWpackages.rows : []).filter((r) => !r.translation_lang || r.translation_lang === 'en');
  const countryRows = dump.JWcountries ? dump.JWcountries.rows : [];
  const subadmin1Rows = dump.JWsubadmin1 ? dump.JWsubadmin1.rows : [];
  const subadmin2Rows = dump.JWsubadmin2 ? dump.JWsubadmin2.rows : [];
  const cityRows = dump.JWcities ? dump.JWcities.rows : [];
  const cityById = byId('JWcities');
  const pageRows = (dump.JWpages ? dump.JWpages.rows : []).filter((r) => !r.translation_lang || r.translation_lang === 'en');

  const latestResumeByUser = {};
  (dump.JWresumes ? dump.JWresumes.rows : []).forEach((r) => {
    const prev = latestResumeByUser[r.user_id];
    if (!prev || H.toDate(r.updated_at) > H.toDate(prev.updated_at)) {
      latestResumeByUser[r.user_id] = r;
    }
  });

  function resolveCity(cityId) {
    const c = cityById[cityId];
    if (!c) return null;
    const sid = c.subadmin1_code ? `${c.country_code}.${c.subadmin1_code}` : null;
    const did = sid && c.subadmin2_code ? `${sid}.${c.subadmin2_code}` : null;
    const state = subadmin1Rows.find((s) => s.code === sid);
    const district = subadmin2Rows.find((d) => d.code === did);
    return {
      cityName: c.name,
      stateName: state ? state.name : '',
      districtName: district ? district.name : '',
      country: c.country_code === 'IN' ? 'India' : c.country_code,
      sid: sid || '',
      did: did || '',
      ctid: String(c.id)
    };
  }

  // =========================================================================
  // STAGE 1: bootstrap the admin user (+ Admin role)
  // =========================================================================
  console.log('== Stage 1: admin/system user ==');

  let adminRole = null;
  if (!DRY_RUN) {
    adminRole = await findOrCreate(Role, { name: 'Admin' }, {
      name: 'Admin',
      description: 'Administrator role with full permissions',
      permissions: ['*'],
      status: 'active'
    }, 'Role');
  } else {
    adminRole = { _id: new mongoose.Types.ObjectId() };
  }

  const oldAdminRow = (dump.JWusers ? dump.JWusers.rows : []).find((r) => Number(r.user_type_id) === 1)
    || { name: 'System Migration', email: 'admin@jobswaale.local', password: null };

  const adminEmail = (oldAdminRow.email || 'admin@jobswaale.local').toLowerCase();
  const adminName = H.splitName(oldAdminRow.name || 'System Admin');
  const adminUser = await findOrCreate(User, emailFilter(adminEmail), {
    firstName: adminName.firstName || 'System',
    lastName: adminName.lastName || 'Admin',
    username: 'admin',
    email: adminEmail,
    password: oldAdminRow.password || 'Admin@123', // legacy bcrypt hash, or a placeholder if none existed
    role: 'Admin',
    roleRef: adminRole ? adminRole._id : null,
    accountType: 'admin',
    status: 'active',
    phone: oldAdminRow.phone || '',
    ip: oldAdminRow.ip_addr || '',
    isDeleted: false,
    login: null,
    updatedLogin: null
  }, 'User');

  if (!adminUser) throw new Error('Could not create or find the admin user - aborting.');

  if (!DRY_RUN && !adminUser.login) {
    adminUser.login = adminUser._id;
    adminUser.updatedLogin = adminUser._id;
    await adminUser.save();
  }
  console.log(`  admin user ${adminUser._id} (${adminUser.email})\n`);

  // =========================================================================
  // STAGE 2: location masters (Country -> State -> District -> City)
  // =========================================================================
  console.log('== Stage 2: location masters ==');

  const countryIdMap = {};
  for (const c of countryRows) {
    const doc = {
      cid: c.code,
      countryName: c.name || c.code,
      status: H.bool(c.active) ? 'active' : 'inactive',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    countryIdMap[c.code] = await findOrCreate(Country, { cid: c.code }, doc, 'Country');
  }
  console.log(`  countries: ${countryRows.length}`);

  const stateIdMap = {};
  for (const s of subadmin1Rows) {
    const cid = s.code.split('.')[0];
    const doc = {
      cid, sid: s.code, stateName: s.name,
      status: H.bool(s.active) ? 'active' : 'inactive',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    stateIdMap[s.code] = await findOrCreate(State, { sid: s.code }, doc, 'State');
  }
  console.log(`  states: ${subadmin1Rows.length}`);

  const districtIdMap = {};
  for (const d of subadmin2Rows) {
    const sid = d.code.split('.').slice(0, 2).join('.');
    const doc = {
      sid, did: d.code, districtName: d.name || d.code,
      status: H.bool(d.active) ? 'active' : 'inactive',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    districtIdMap[d.code] = await findOrCreate(District, { did: d.code }, doc, 'District');
  }
  console.log(`  districts: ${subadmin2Rows.length}`);

  let cityCount = 0;
  const cityIdMap = {};
  for (const c of cityRows) {
    const sid = c.subadmin1_code ? `${c.country_code}.${c.subadmin1_code}` : null;
    const did = sid && c.subadmin2_code ? `${sid}.${c.subadmin2_code}` : null;
    if (!sid || !did || !stateIdMap[sid] || !districtIdMap[did]) continue;
    const doc = {
      cid: c.country_code, sid, did, ctid: String(c.id), cityName: c.name,
      status: H.bool(c.active) ? 'active' : 'inactive',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    cityIdMap[c.id] = await findOrCreate(City, { ctid: String(c.id) }, doc, 'City');
    cityCount++;
  }
  console.log(`  cities: ${cityCount} (of ${cityRows.length} in dump; rest lacked a matching state/district code)\n`);

  // =========================================================================
  // STAGE 3: simple master/lookup tables
  // =========================================================================
  console.log('== Stage 3: master data (industry types, categories, job types, qualifications, plans, pages) ==');

  const industryTypeIdMap = {};
  for (const r of industryTypeRows) {
    const doc = {
      id: String(r.id), industryType: String(r.name || '').trim(), sortingNo: parseInt(r.id, 10) || 0,
      status: H.bool(r.active) ? 'active' : 'inactive',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    industryTypeIdMap[r.id] = await findOrCreate(IndustryType, { id: String(r.id) }, doc, 'IndustryType');
  }
  console.log(`  industry types: ${industryTypeRows.length}`);

  const jobCategoryIdMap = {};
  let sortNo = 0;
  for (const r of categoryRows) {
    const doc = {
      id: String(r.id), categoryName: r.name, sortingNo: sortNo++,
      status: H.bool(r.active) ? 'active' : 'inactive',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    jobCategoryIdMap[r.id] = await findOrCreate(JobCategory, { id: String(r.id) }, doc, 'JobCategory');
  }
  console.log(`  job categories: ${categoryRows.length}`);

  const jobTypeIdMap = {};
  sortNo = 0;
  for (const r of adTypeRows) {
    const doc = {
      id: String(r.id), jobType: r.name, sortingNo: sortNo++,
      status: H.bool(r.active) ? 'active' : 'inactive',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    jobTypeIdMap[r.id] = await findOrCreate(JobType, { id: String(r.id) }, doc, 'JobType');
  }
  console.log(`  job types: ${adTypeRows.length}`);
  const defaultJobType = jobTypeIdMap[adTypeRows[0] ? adTypeRows[0].id : null] || null;

  // Qualifications: derived from free text on JWusers/JWads, deduplicated
  // case-insensitively (first-seen casing wins for display).
  const qualByLower = new Map();
  const addQual = (raw) => {
    if (!H.nonEmpty(raw)) return;
    const key = raw.trim().toLowerCase();
    if (!qualByLower.has(key)) qualByLower.set(key, raw.trim());
  };
  (dump.JWusers ? dump.JWusers.rows : []).forEach((r) => addQual(r.qualification));
  (dump.JWads ? dump.JWads.rows : []).forEach((r) => addQual(r.qualification));
  const qualificationIdMap = {}; // lowercase text -> Qualification doc
  sortNo = 0;
  for (const [lowerKey, displayName] of qualByLower.entries()) {
    const doc = {
      id: String(sortNo + 1), name: displayName, sortingNo: sortNo++, status: 'active',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    qualificationIdMap[lowerKey] = await findOrCreate(
      Qualification, { name: new RegExp(`^${escapeRegex(displayName)}$`, 'i') }, doc, 'Qualification'
    );
  }
  console.log(`  qualifications (derived from free text): ${qualByLower.size}`);

  const planIdMap = {};
  for (const r of packageRows) {
    const validityMap = { 7: 'Weekly', 30: 'Monthly', 90: 'Quarterly', 365: 'Yearly' };
    const validity = validityMap[parseInt(r.duration, 10)] || 'Monthly';
    const doc = {
      category: 'Employer', planName: r.name, planSubtitle: r.short_name || '',
      cost: Number(r.price) || 0, planValidity: validity,
      planType: (Number(r.price) || 0) > 0 ? 'Paid' : 'Free',
      displayOrder: parseInt(r.id, 10) || 0, badge: r.short_name || '', showBadge: H.bool(r.has_badge),
      status: H.bool(r.active) ? 'active' : 'inactive',
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, isDeleted: false
    };
    planIdMap[r.id] = await findOrCreate(Plan, { planName: r.name }, doc, 'Plan');
  }
  console.log(`  plans: ${packageRows.length}`);

  let pageCount = 0;
  for (const r of pageRows) {
    if (!r.slug) continue;
    const doc = {
      title: r.title || r.name || r.slug, slug: r.slug, html: r.content || '',
      published: H.bool(r.active),
      ip: '', login: adminUser._id, updatedLogin: adminUser._id, createdBy: adminUser._id, isDeleted: false
    };
    await findOrCreate(Page, { slug: r.slug }, doc, 'Page');
    pageCount++;
  }
  console.log(`  pages: ${pageCount}\n`);

  // =========================================================================
  // STAGE 4: users -> User + Employer/Jobseeker profile
  // =========================================================================
  console.log('== Stage 4: users, employers, jobseekers ==');
  const oldUserIdToNewUserId = {};
  const oldUserIdToEmployerId = {};
  const oldUserIdToJobseekerId = {};
  let employerCount = 0;
  let jobseekerCount = 0;

  for (const u of (dump.JWusers ? dump.JWusers.rows : [])) {
    const typeId = Number(u.user_type_id);
    if (typeId === 1) {
      oldUserIdToNewUserId[u.id] = adminUser._id;
      continue;
    }

    const email = (u.email || '').toLowerCase().trim();
    if (!email) {
      warn(`JWusers.id=${u.id} has no email, skipping user entirely.`);
      continue;
    }

    const role = typeId === 2 ? 'Employer' : 'Jobseeker';
    const accountType = typeId === 2 ? 'employer' : 'jobseeker';
    const { firstName, lastName } = H.splitName(u.name);

    const userDoc = {
      firstName, lastName,
      username: email.split('@')[0] + (u.id ? `_${u.id}` : ''),
      email,
      password: u.password || 'Temp@123',
      phone: u.phone || '',
      companyName: typeId === 2 ? (u.company_name || '') : '',
      designation: u.designation || '',
      role, accountType,
      status: H.userStatus(u),
      lastLogin: H.toDate(u.last_login_at),
      ip: u.ip_addr || '',
      isDeleted: !!u.deleted_at,
      login: adminUser._id,
      updatedLogin: adminUser._id
    };

    const newUser = await findOrCreate(User, emailFilter(email), userDoc, 'User');
    if (!newUser) continue; // creation failed and was already logged
    oldUserIdToNewUserId[u.id] = newUser._id;

    const loc = resolveCity(u.city_id);

    if (typeId === 2) {
      const employerDoc = {
        userId: newUser._id,
        companyName: u.company_name || u.name || '',
        contactPerson: u.name || '',
        phone: u.phone || '',
        industryType: H.nonEmpty(u.industry_type) && industryTypeIdMap[u.industry_type]
          ? industryTypeIdMap[u.industry_type]._id : undefined,
        website: u.company_website || '',
        description: u.company_description || '',
        country: loc ? loc.country : 'India',
        state: loc ? loc.stateName : '',
        district: loc ? loc.districtName : '',
        city: loc ? loc.cityName : (u.location || ''),
        address: u.address || '',
        gstNumber: u.gst_no || '',
        logo: u.logo || '',
        status: H.profileStatus(u),
        isVerified: false,
        ip: u.ip_addr || '',
        login: newUser._id,
        updatedLogin: adminUser._id,
        isDeleted: !!u.deleted_at
      };
      const employer = await findOrCreate(Employer, { userId: newUser._id }, employerDoc, 'Employer');
      if (employer) { oldUserIdToEmployerId[u.id] = employer._id; employerCount++; }
    } else {
      const resume = latestResumeByUser[u.id];
      const qualDoc = H.nonEmpty(u.qualification) ? qualificationIdMap[u.qualification.trim().toLowerCase()] : null;

      const jobseekerDoc = {
        userId: newUser._id,
        name: u.name || '',
        phone: u.phone || '',
        gender: H.genderName(u.gender_id, genderTable) || '',
        qualification: qualDoc ? qualDoc._id : null,
        experience: u.experience || '',
        expectedSalary: u.preferred_salary || '',
        preferredLocation: u.preferred_location || '',
        country: loc ? loc.country : 'India',
        state: loc ? loc.stateName : '',
        district: loc ? loc.districtName : '',
        city: loc ? loc.cityName : (u.location || ''),
        address: u.address || '',
        resume: (resume && resume.filename) || u.filename || '',
        designation: u.job_type || '',
        status: H.profileStatus(u),
        ip: u.ip_addr || '',
        login: newUser._id,
        updatedLogin: adminUser._id,
        isDeleted: !!u.deleted_at
      };
      const jobseeker = await findOrCreate(Jobseeker, { userId: newUser._id }, jobseekerDoc, 'Jobseeker');
      if (jobseeker) { oldUserIdToJobseekerId[u.id] = jobseeker._id; jobseekerCount++; }
    }
  }
  console.log(`  users: ${Object.keys(oldUserIdToNewUserId).length}, employers: ${employerCount}, jobseekers: ${jobseekerCount}\n`);

  // =========================================================================
  // STAGE 5: JWads -> Job
  // =========================================================================
  console.log('== Stage 5: jobs ==');
  const oldAdIdToJobId = {};
  let jobCount = 0;
  const firstCategoryId = Object.keys(jobCategoryIdMap)[0];

  for (const ad of (dump.JWads ? dump.JWads.rows : [])) {
    const ownerUserId = oldUserIdToNewUserId[ad.user_id];
    if (!ownerUserId) {
      warn(`JWads.id=${ad.id} references missing user_id=${ad.user_id}, skipping job.`);
      continue;
    }

    const loc = resolveCity(ad.city_id);
    const category = ad.category_id && jobCategoryIdMap[ad.category_id];
    const jobType = (ad.ad_type_id && jobTypeIdMap[ad.ad_type_id]) || defaultJobType;
    const qual = H.nonEmpty(ad.qualification) ? qualificationIdMap[ad.qualification.trim().toLowerCase()] : null;
    const salaryType = ad.salary_type_id && salaryTypeRows.find((s) => s.id === ad.salary_type_id);
    const plan = ad.package_id && planIdMap[ad.package_id];

    let workMode = 'Onsite';
    if (ad.work_location) {
      const lowerLoc = ad.work_location.toLowerCase();
      if (lowerLoc.includes('remote') || lowerLoc.includes('wfh')) workMode = 'Work from Home';
      else if (lowerLoc.includes('hybrid')) workMode = 'Hybrid';
    }

    let jobStatus = 'active';
    if (ad.deleted_at) jobStatus = 'inactive';
    else if (ad.status && ad.status.toLowerCase() === 'pending') jobStatus = 'pending';
    else if (ad.status && ad.status.toLowerCase() === 'accept') jobStatus = 'active';
    else if (ad.status && ad.status.toLowerCase() === 'closed') jobStatus = 'closed';

    const jobLocations = [];
    if (ad.work_location) jobLocations.push(...ad.work_location.split(',').map((l) => l.trim()).filter(Boolean));
    if (loc && loc.cityName && !jobLocations.includes(loc.cityName)) jobLocations.push(loc.cityName);
    if (jobLocations.length === 0) jobLocations.push('Unknown');

    const skills = [];
    if (ad.qualification) {
      skills.push(...ad.qualification.split(/[,;]/).map((s) => s.trim()).filter((s) => s.length > 1));
    }

    const companyName = ad.company_name || '';
    const jobTitle = ad.title || 'Untitled role';

    const jobDoc = {
      postingDate: H.toDate(ad.created_at) || new Date(),
      jobTitle,
      jobCategory: category ? category._id : (firstCategoryId ? jobCategoryIdMap[firstCategoryId]._id : null),
      jobType: jobType ? jobType._id : null,
      vacancies: parseInt(ad.vacancy, 10) || 1,
      workMode,
      jobLocations,
      description: ad.description || '',
      jobSummary: ad.description ? ad.description.substring(0, 200) : '',
      qualification: qual ? qual._id : null,
      experience: ad.experience || 'Not specified',
      salary: ad.salary || '',
      minSalary: ad.salary_min !== null && ad.salary_min !== undefined ? Number(ad.salary_min) : null,
      maxSalary: ad.salary_max !== null && ad.salary_max !== undefined ? Number(ad.salary_max) : null,
      salaryUnit: salaryType ? salaryType.name : '',
      salaryNegotiable: H.bool(ad.negotiable),
      skills,
      country: (loc && loc.country) || 'India',
      state: (loc && loc.stateName) || 'Unknown',
      district: (loc && loc.districtName) || 'Unknown',
      city: (loc && loc.cityName) || ad.work_location || 'Unknown',
      companyName,
      contactPerson: ad.contact_name || '',
      email: (ad.contact_email || '').toLowerCase(),
      phone: ad.contact_phone || '',
      currentPlan: plan ? plan._id : null,
      status: jobStatus,
      ip: ad.ip_addr || '',
      login: ownerUserId,
      updatedLogin: adminUser._id,
      isDeleted: !!ad.deleted_at
    };

    // Compound key: scoped to the owning account + title + company, so two
    // unrelated jobs that happen to share a title never collide (this is
    // the fix for the old bug where only the first field was matched).
    const jobFilter = { login: ownerUserId, jobTitle, companyName };
    const job = await findOrCreate(Job, jobFilter, jobDoc, 'Job');
    if (job) { oldAdIdToJobId[ad.id] = job._id; jobCount++; }
  }
  console.log(`  jobs: ${jobCount}\n`);

  // =========================================================================
  // STAGE 6: JWapply -> Application
  // =========================================================================
  console.log('== Stage 6: applications ==');
  let applicationCount = 0;

  for (const ap of (dump.JWapply ? dump.JWapply.rows : [])) {
    const jobId = oldAdIdToJobId[ap.post_id];
    const candidateId = oldUserIdToJobseekerId[ap.user_id];
    if (!jobId || !candidateId) {
      warn(`JWapply.id=${ap.id} could not be mapped (post_id=${ap.post_id} -> job ${!!jobId}, user_id=${ap.user_id} -> jobseeker ${!!candidateId}), skipping.`);
      continue;
    }

    const statusMap = {
      pending: 'Applied', Accept: 'Shortlisted', Reject: 'Rejected',
      Interview: 'Interview', Reviewed: 'Reviewed', Offered: 'Offered'
    };
    const newStatus = statusMap[ap.status] || 'Applied';

    const doc = {
      job: jobId,
      candidate: candidateId,
      status: newStatus,
      appliedDate: H.toDate(ap.created_at) || new Date()
    };

    // Compound key: job + candidate together (this is the fix for the
    // old bug where the filter collapsed to just {job}, which made every
    // application to the same job overwrite the same document).
    const applied = await findOrCreate(Application, { job: jobId, candidate: candidateId }, doc, 'Application');
    if (applied) applicationCount++;
  }
  console.log(`  applications: ${applicationCount}\n`);

  // =========================================================================
  // Wrap up
  // =========================================================================
  if (DRY_RUN) {
    console.log('== Dry Run Output ==');
    for (const [name, docs] of Object.entries(buckets)) {
      const filePath = path.join(OUT_DIR, `${name}.json`);
      fs.writeFileSync(filePath, JSON.stringify(docs, null, 2));
      console.log(`  Written ${docs.length} document(s) that WOULD be created -> ${name}.json`);
    }
    console.log(`\nTotal documents that would be created: ${Object.values(buckets).reduce((a, b) => a + b.length, 0)}`);
  }

  fs.writeFileSync(path.join(OUT_DIR, 'report.json'), JSON.stringify(report, null, 2));

  console.log('\n== Summary ==');
  console.log('Created:', JSON.stringify(report.counts, null, 2));
  console.log('Skipped (already existed):', JSON.stringify(report.skipped, null, 2));
  if (report.warnings.length) console.log(`\n${report.warnings.length} warning(s) - see migrate/output/report.json for the full list.`);
  if (report.errors.length) console.log(`\n${report.errors.length} error(s) - see migrate/output/report.json for the full list.`);

  if (!DRY_RUN) await mongoose.disconnect();
  console.log('\nDone.');
}

main().catch(async (err) => {
  console.error('Migration failed:', err);
  try { await mongoose.disconnect(); } catch (_) { /* already disconnected */ }
  process.exit(1);
});