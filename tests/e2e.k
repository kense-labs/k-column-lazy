import std;
import column_lazy from "..";

fn main() {
    let ops: i64[3] = [1, 2, 3];
    let r = column_lazy::plan_query(ops[..], 3, 100);
    assert(r.ok && r.stages == 3 && r.estimated_rows == 50);

    let bad_ops: i64[2] = [2, 3];
    let bad = column_lazy::plan_query(bad_ops[..], 2, 100);
    assert(!bad.ok && bad.rc == 2);
    assert(column_lazy::lazy_diagnostic(bad.rc) == "lazy plan must start with SCAN(1) and not repeat SCAN");
    print("E2E OK");
}
