import std;
import datafile_dta from "..";

fn main() {
    let t = datafile_dta::read_table("<stata_dta>", 118, 10, 200);
    assert(t.ok && t.release == 118 && t.k_vars == 10 && t.n_obs == 200);

    let bad = datafile_dta::read_table("<stata_dta>", 115, 10, 200);
    assert(!bad.ok && bad.rc == 2);
    assert(datafile_dta::dta_diagnostic(bad.rc) == "unsupported_dta_release");
    print("E2E OK");
}
