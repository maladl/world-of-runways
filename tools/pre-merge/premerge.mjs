// vault-io pre-merge starter, version 1 (made by menu 22).
// Boss runs this file from main before a review and before every merge. It checks almost nothing, on purpose: it fails on every file it does not
// know, so nobody can build on an empty check. The first ticket of the lane named below replaces it with the real check of the project. Keep the
// real check and everything it needs in tools/pre-merge/: while this starter is on main, nothing else can be merged.
// Node built-ins only. Output is plain ASCII and ends with the line "passed: N   failed: M". Exit 0 = pass, 1 = fail.
import { readFileSync, readdirSync } from 'node:fs';
import { join } from 'node:path';

const LANE = 'world-of-runways';
const KNOWN = [".gitattributes",".gitignore","README.md","boss-project.json","tools/pre-merge/premerge.mjs"];
const SCRIPT = 'tools/pre-merge/premerge.mjs';
const FOLDER = 'tools/pre-merge/';
// Only the owner changes these two, directly on main (Boss 1.0.0). They may exist; no lane may change them.
const OWNER_FILES = ['boss-libraries.json', 'boss-secrets.json'];

const root = process.cwd();
let passed = 0;
let failed = 0;
const ascii = (s) => String(s).replace(/[^\x20-\x7e]/g, '?').slice(0, 300);
const check = (what, fn) => {
  let problems;
  try { problems = fn(); } catch (e) { problems = [`the check itself could not run: ${e.message}`]; }
  if (problems.length === 0) { passed += 1; console.log(`ok    ${what}`); return; }
  failed += 1;
  console.log(`FAIL  ${what}`);
  for (const p of problems.slice(0, 20)) console.log(`      ${ascii(p)}`);
  if (problems.length > 20) console.log(`      and ${problems.length - 20} more`);
};

console.log('vault-io pre-merge starter 1');

check('the project file is there and has its parts', () => {
  const f = JSON.parse(readFileSync(join(root, 'boss-project.json'), 'utf8'));
  const bad = [];
  const keys = Object.keys(f).sort().join(',');
  if (keys !== 'components,pre_merge,shared,task_types,version') bad.push(`unexpected keys: ${keys}`);
  if (f.version !== 1) bad.push('version must be 1');
  if (!Array.isArray(f.components) || f.components.length === 0) bad.push('components are missing');
  if (!Array.isArray(f.task_types) || f.task_types.length === 0) bad.push('task_types are missing');
  if (f.shared !== null && f.shared?.owner?.lane !== LANE) bad.push(`the shared files must belong to the lane ${LANE}`);
  if (!Array.isArray(f.pre_merge?.args) || f.pre_merge.args.length === 0) bad.push('pre_merge is missing: Boss would merge nothing');
  return bad;
});

check('every file is known to the starter', () => {
  const bad = [];
  let sawScript = false;
  const walk = (rel) => {
    for (const e of readdirSync(join(root, rel), { withFileTypes: true })) {
      const p = rel === '' ? e.name : `${rel}/${e.name}`;
      if (p === '.git') continue;   // a clone run by hand; a commit cannot hold it
      if (e.isSymbolicLink()) { bad.push(`${p} is a link`); continue; }
      if (e.isDirectory()) { walk(p); continue; }
      if (!e.isFile()) { bad.push(`${p} is not a plain file`); continue; }
      if (p === SCRIPT) sawScript = true;
      if (!KNOWN.includes(p) && !OWNER_FILES.includes(p)) bad.push(`${p} is not known: the real check has to come first`);
    }
  };
  walk('');
  if (!sawScript) bad.push(`${SCRIPT} is missing`);
  return bad;
});

check('only the lane that brings the real check works while the starter is in place', () => {
  const lane = process.env.BOSS_LANE ?? '';
  return lane === LANE ? [] : [`the lane is "${lane}", not ${LANE}`];
});

// Before a review Boss gives the lane but not the list of changed files; before a merge it gives both.
const listFile = process.env.BOSS_CHANGED_PATHS ?? '';
if (listFile !== '') {
  check('only the check script and its folder change', () => {
    const changed = readFileSync(listFile, 'utf8').split('\n').map((l) => l.replace(/\r$/, '')).filter((l) => l !== '');
    if (changed.length === 0) return ['the list of changed files is empty'];
    return changed.filter((p) => !p.startsWith(FOLDER))
      .map((p) => (OWNER_FILES.includes(p) ? `${p} may only be changed by the owner, directly on main` : `${p} may not be changed yet: only files in ${FOLDER}`));
  });
} else {
  console.log('note  no list of changed files (normal before a review)');
}

console.log(`passed: ${passed}   failed: ${failed}`);
process.exitCode = failed === 0 ? 0 : 1;
