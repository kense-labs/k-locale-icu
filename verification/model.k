import std;
import locale_icu from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for l_i in 0..4 {
        for c_i in 0..4 {
            for hz in 0..2 {
                let loc = l_i - 1;
                let cnt = c_i - 1;
                let exp = loc >= 0 && cnt >= 0;
                let r = locale_icu::localize(loc, cnt, hz == 1);
                let fb = loc > 2;
                let eff = if fb { 0 } else { loc };
                let ecat = if cnt == 0 && hz == 1 { 0 } else if eff == 0 && cnt == 1 { 1 } else { 2 };
                let post = if exp {
                    r.rc == 0 && r.category == ecat && r.used_fallback == fb
                } else {
                    r.rc == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
