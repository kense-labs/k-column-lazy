namespace column_lazy_core;

import std;

// op: 1=SCAN, 2=FILTER, 3=PROJECT, 4=AGG
inline fn valid_stage(op: i64) -> bool {
    return op >= 1 && op <= 4;
}

inline fn est_rows(rows: i64, op: i64) -> i64 {
    if op == 2 { return (rows + 1) / 2; }
    if op == 4 { return if rows > 0 { 1 } else { 0 }; }
    return rows;
}
