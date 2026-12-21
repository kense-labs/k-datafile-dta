namespace datafile_dta;

import std;
import .internal.datafile_dta_core;

struct DtaTable {
    ok:      bool = false,
    rc:      i64  = 0,
    release: i64  = 0,
    k_vars:  i64  = 0,
    n_obs:   i64  = 0,
}

inline fn dta_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_stata_dta_header"; }
    if rc == 2 { return "unsupported_dta_release"; }
    return "invalid_dta_dimensions";
}

inline fn read_table(tag: const u8[:], release: i64, k_vars: i64, n_obs: i64) -> DtaTable {
    if !datafile_dta_core::has_dta_tag(tag) {
        return DtaTable { ok: false, rc: 1, .. };
    }
    if release < 117 || release > 119 {
        return DtaTable { ok: false, rc: 2, .. };
    }
    if k_vars <= 0 || n_obs < 0 {
        return DtaTable { ok: false, rc: 3, .. };
    }
    return DtaTable { ok: true, rc: 0, release: release, k_vars: k_vars, n_obs: n_obs };
}
