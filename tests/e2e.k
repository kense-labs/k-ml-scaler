import std;
import math;
import ml_scaler from "..";

fn main() {
    let xs = [2.0, 4.0, 100.0];
    let r = ml_scaler::fit_scale(xs[..], 2);
    assert(r.ok && abs(r.mean - 3.0) < 1.0e-12 && abs(r.std_dev - 1.0) < 1.0e-12 && abs(r.scaled[0] + 1.0) < 1.0e-12 && abs(r.scaled[2] - 97.0) < 1.0e-12);

    let flat = [5.0, 5.0, 9.0];
    let bad = ml_scaler::fit_scale(flat[..], 2);
    assert(!bad.ok && bad.rc == 2);
    assert(ml_scaler::scaler_diagnostic(bad.rc) == "zero standard deviation on training split");
    print("E2E OK");
}
