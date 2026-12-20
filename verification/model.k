import std;
import collab_calendar from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let s2s: const i64[4] = [8, 10, 12, 15];
    let e2s: const i64[4] = [8, 12, 14, 20];
    for i in 0..4 {
        for j in 0..4 {
            let s: const i64[2] = [9, s2s[i]];
            let e: const i64[2] = [12, e2s[j]];
            let exp = e2s[j] > s2s[i];
            let r = collab_calendar::find_conflicts(s[..], e[..], 2);
            let wov = 9 < e2s[j] && s2s[i] < 12;
            let post = if exp { r.rc == 0 && r.has_conflict == wov } else { r.rc == 2 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
