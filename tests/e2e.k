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
    // edge coverage
    let e_n = column_lazy::plan_query(ops[..], 0, 100);
    assert(!e_n.ok && e_n.rc == 1 && column_lazy::lazy_diagnostic(e_n.rc) == "empty plan or invalid stage opcode");
    let bad_st: i64[2] = [1, 99];
    let e_st = column_lazy::plan_query(bad_st[..], 2, 100);
    assert(!e_st.ok && e_st.rc == 1);
    let dup_scan: i64[2] = [1, 1];
    let e_dup = column_lazy::plan_query(dup_scan[..], 2, 100);
    assert(!e_dup.ok && e_dup.rc == 2);
    print("E2E OK");
}
