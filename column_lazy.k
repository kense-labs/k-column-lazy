namespace column_lazy;

import std;
import .internal.column_lazy_core;

struct PlanSummary {
    ok:             bool = false,
    rc:             i64  = 0,
    stages:         i64  = 0,
    estimated_rows: i64  = 0,
}

inline fn lazy_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty plan or invalid stage opcode"; }
    return "lazy plan must start with SCAN(1) and not repeat SCAN";
}

inline fn plan_query(ops: const i64[:], n: i64, base_rows: i64) -> PlanSummary {
    if n <= 0 || n > ops.len || base_rows < 0 {
        return PlanSummary { ok: false, rc: 1, stages: 0, estimated_rows: 0 };
    }
    if ops[0] != 1 {
        return PlanSummary { ok: false, rc: 2, stages: 0, estimated_rows: 0 };
    }
    var rows = base_rows;
    for i in 1..n {
        if !column_lazy_core::valid_stage(ops[i]) {
            return PlanSummary { ok: false, rc: 1, stages: 0, estimated_rows: 0 };
        }
        if ops[i] == 1 {
            return PlanSummary { ok: false, rc: 2, stages: 0, estimated_rows: 0 };
        }
        rows = column_lazy_core::est_rows(rows, ops[i]);
    }
    return PlanSummary { ok: true, rc: 0, stages: n, estimated_rows: rows };
}
