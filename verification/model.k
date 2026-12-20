import std;
import datafile_dta from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tags: const u8[:][2] = ["<stata_dta>", "<other>"];
    let rels: const i64[4]   = [115, 117, 118, 120];
    let ks:   const i64[2]   = [0, 4];
    for ti in 0..2 {
        for ri in 0..4 {
            for ki in 0..2 {
                let exp = ti == 0 && rels[ri] >= 117 && rels[ri] <= 119 && ks[ki] > 0;
                let r = datafile_dta::read_table(tags[ti], rels[ri], ks[ki], 50);
                let post = if exp { r.rc == 0 && r.release == rels[ri] && r.k_vars == 4 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
