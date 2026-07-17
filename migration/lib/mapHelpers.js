/**
 * lib/mapHelpers.js
 * -----------------------------------------------------------------------
 * Small, pure, unit-testable helpers used while mapping legacy MySQL rows
 * onto the new Mongoose document shapes. No I/O in this file.
 * -----------------------------------------------------------------------
 */

'use strict';

function toDate(v) {
  if (!v) return null;
  if (v instanceof Date) return v;
  const s = String(v);
  if (s.startsWith('0000-00-00')) return null;
  const d = new Date(s.replace(' ', 'T') + (s.length <= 10 ? 'T00:00:00' : 'Z'));
  return isNaN(d.getTime()) ? null : d;
}

function bool(v) {
  return v === 1 || v === '1' || v === true;
}

function nonEmpty(v) {
  return v !== null && v !== undefined && String(v).trim() !== '';
}

function splitName(fullName) {
  const n = String(fullName || '').replace(/\s+/g, ' ').trim();
  if (!n) return { firstName: '', lastName: '' };
  const parts = n.split(' ');
  return { firstName: parts.shift(), lastName: parts.join(' ') };
}

function slugify(text) {
  return String(text || '')
    .toLowerCase()
    .trim()
    .replace(/\s+/g, '-')
    .replace(/[^\w-]+/g, '')
    .replace(/--+/g, '-')
    .replace(/^-+/, '')
    .replace(/-+$/, '');
}

// Legacy JWusers combines `active`, `blocked`, `closed` flags into what
// the new User schema models as a single 'active' | 'inactive' | 'suspended' enum.
function userStatus(u) {
  if (bool(u.blocked) || bool(u.closed)) return 'suspended';
  return bool(u.active) ? 'active' : 'inactive';
}

// Employer/Jobseeker profile status enum is 'active' | 'pending' | 'blacklist'
// (different from User.status above) - same legacy flags, different mapping.
function profileStatus(u) {
  if (bool(u.blocked)) return 'blacklist';
  return bool(u.active) ? 'active' : 'pending';
}

// JWgender ids: legacy seeds English + a couple of translated duplicate
// rows (e.g. 1/3/5 = Male in different languages, 2/4/6 = Female). Falls
// back to matching against JWgender table text if the id isn't in the map.
const GENDER_ID_FALLBACK = { 1: 'Male', 3: 'Male', 5: 'Male', 2: 'Female', 4: 'Female', 6: 'Female' };
function genderName(genderId, genderTable) {
  if (!genderId) return '';
  const row = genderTable ? genderTable[genderId] : null;
  if (row && row.name) {
    const n = row.name.trim().toLowerCase();
    if (n === 'male') return 'Male';
    if (n === 'female') return 'Female';
    return 'Other';
  }
  return GENDER_ID_FALLBACK[genderId] || '';
}

module.exports = {
  toDate, bool, nonEmpty, splitName, slugify, userStatus, profileStatus, genderName
};
