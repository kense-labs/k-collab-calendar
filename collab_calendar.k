namespace collab_calendar;

import std;
import .internal.collab_calendar_core;

struct ConflictReport {
    ok:             bool = false,
    rc:             i64  = 0,
    conflict_pairs: i64  = 0,
    has_conflict:   bool = false,
}

inline fn calendar_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_calendar_list"; }
    return "invalid_meeting_interval";
}

inline fn find_conflicts(starts: const i64[:], ends: const i64[:], n: i64) -> ConflictReport {
    if n <= 0 || n > 16 || n > starts.len || n > ends.len {
        return ConflictReport { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if !collab_calendar_core::valid_slot(starts[i], ends[i]) {
            return ConflictReport { ok: false, rc: 2, .. };
        }
    }
    var pairs: i64 = 0;
    for i in 0..n {
        for j in (i + 1)..n {
            if starts[i] < ends[j] && starts[j] < ends[i] {
                pairs += 1;
            }
        }
    }
    return ConflictReport { ok: true, rc: 0, conflict_pairs: pairs, has_conflict: pairs > 0 };
}
