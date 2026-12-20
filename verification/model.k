import std;
import column_lazy from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for o0 in 1..3 {
        for o1 in 1..6 {
            for n in 0..3 {
                let ops: i64[2] = [o0, o1];
                let exp = n > 0 && o0 == 1 && (n == 1 || (o1 >= 2 && o1 <= 4));
                var wr: i64 = 10;
                if exp && n == 2 {
                    if o1 == 2 { wr = 5; }
                    else if o1 == 4 { wr = 1; }
                }
                let r = column_lazy::plan_query(ops[..], n, 10);
                let post = if exp { r.rc == 0 && r.stages == n && r.estimated_rows == wr } else { r.rc > 0 && r.stages == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
