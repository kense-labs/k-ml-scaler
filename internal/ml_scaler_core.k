namespace ml_scaler_core;

import std;
import math;

inline fn train_mean_std(xs: const f64[:], tn: i64, out_m: f64&, out_s: f64&) {
    var m = 0.0;
    for i in 0..tn { m += xs[i]; }
    m /= (tn * 1.0);
    var v = 0.0;
    for i in 0..tn { let d = xs[i] - m; v += d * d; }
    out_m = m;
    out_s = sqrt(v / (tn * 1.0));
}
