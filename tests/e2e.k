import std;
import collab_calendar from "..";

fn main() {
    // [9,10) and [10,11) back-to-back -> no conflict
    let s1: const i64[2] = [9, 10];
    let e1: const i64[2] = [10, 11];
    let r1 = collab_calendar::find_conflicts(s1[..], e1[..], 2);
    assert(r1.ok && !r1.has_conflict && r1.conflict_pairs == 0);

    let bs: const i64[1] = [10];
    let be: const i64[1] = [10];
    let bad = collab_calendar::find_conflicts(bs[..], be[..], 1);
    assert(!bad.ok && bad.rc == 2);
    assert(collab_calendar::calendar_diagnostic(bad.rc) == "invalid_meeting_interval");

    let b1 = collab_calendar::find_conflicts(s1[..], e1[..], 0);
    assert(!b1.ok && b1.rc == 1);
    assert(collab_calendar::calendar_diagnostic(0) == "ok");
    assert(collab_calendar::calendar_diagnostic(1) == "empty_calendar_list");
    print("E2E OK");
}
