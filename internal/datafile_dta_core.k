namespace datafile_dta_core;

import std;

inline fn has_dta_tag(s: const u8[:]) -> bool {
    let t: const u8[:] = "<stata_dta>";
    if s.len < t.len { return false; }
    for i in 0..t.len {
        if s[i] != t[i] { return false; }
    }
    return true;
}
