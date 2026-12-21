namespace collab_calendar_core;

import std;

inline fn valid_slot(s: i64, e: i64) -> bool {
    return s >= 0 && e > s;
}
