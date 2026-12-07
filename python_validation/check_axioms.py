"""Fail closed if expected #print axioms profiles are absent or unapproved."""
import re
import sys

expected = {
    'error_recursion_aux', 'affine_loop_exact', 'certified_two_point',
    'certified_two_point_seg', 'certified_iterate_bound', 'upper_cap_sound',
    'c0_ref_domain', 'c0_slice_domain', 'c0_certificate', 'c0_exact',
    'c0_bad_k_valid', 'c0_bad_denominator', 'c0_false_rejection',
}
allowed = {'propext', 'Classical.choice', 'Quot.sound'}
seen = {}
for path in sys.argv[1:]:
    with open(path, encoding='utf-8') as f:
        s = f.read()
    for name, deps in re.findall(r"'SoundSlices\.([^']+)' depends on axioms: \[([^\]]*)\]", s):
        seen[name] = {x.strip() for x in deps.split(',') if x.strip()}
    for name in re.findall(r"'SoundSlices\.([^']+)' does not depend on any axioms", s):
        seen[name] = set()
    if 'sorryAx' in s or 'declaration uses \u0027sorry\u0027' in s:
        raise SystemExit('FAIL: sorry')
if set(seen) != expected:
    raise SystemExit(f'FAIL: missing/unexpected profiles: {expected-set(seen)} / {set(seen)-expected}')
for name, deps in seen.items():
    if deps - allowed:
        raise SystemExit(f'FAIL: {name}: {deps-allowed}')
    print(name, sorted(deps))
print('Axiom gate PASS')
