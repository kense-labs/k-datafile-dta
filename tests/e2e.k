import std;
import datafile_dta from "..";

fn main() {
    let t = datafile_dta::read_table("<stata_dta>", 118, 10, 200);
    assert(t.ok && t.release == 118 && t.k_vars == 10 && t.n_obs == 200);

    let bad = datafile_dta::read_table("<stata_dta>", 115, 10, 200);
    assert(!bad.ok && bad.rc == 2);
    assert(datafile_dta::dta_diagnostic(bad.rc) == "unsupported_dta_release");

    let b1 = datafile_dta::read_table("<other>", 118, 10, 200);
    assert(!b1.ok && b1.rc == 1);
    let b3 = datafile_dta::read_table("<stata_dta>", 118, 0, 200);
    assert(!b3.ok && b3.rc == 3);
    assert(datafile_dta::dta_diagnostic(0) == "ok");
    assert(datafile_dta::dta_diagnostic(1) == "missing_stata_dta_header");
    assert(datafile_dta::dta_diagnostic(3) == "invalid_dta_dimensions");
    print("E2E OK");
}
