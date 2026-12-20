import std;
import math;
import ml_scaler from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tn in 1..5 {
        for flat in 0..2 {
            let xs = if flat == 1 { [3.0, 3.0, 3.0] } else { [1.0, 3.0, 5.0] };
            let res = ml_scaler::fit_scale(xs[..], tn);
            let expected = tn >= 2 && tn <= 3 && flat == 0;
            let post = if expected {
                res.rc == 0 && res.std_dev > 0.0 && abs(res.scaled[0] + res.scaled[tn - 1]) < 1.0e-12
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
