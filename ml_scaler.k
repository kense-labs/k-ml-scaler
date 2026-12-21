namespace ml_scaler;

import std;
import math;
import .internal.ml_scaler_core;

struct ScaleResult {
    ok:      bool    = false,
    rc:      i64     = 0,
    mean:    f64     = 0.0,
    std_dev: f64     = 0.0,
    scaled:  f64[32] = [0.0; 32],
}

inline fn scaler_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid sample size or train_n"; }
    return "zero standard deviation on training split";
}

inline fn fit_scale(xs: const f64[:], train_n: i64) -> ScaleResult {
    let n = xs.len;
    if n < 2 || n > 32 {
        return ScaleResult { ok: false, rc: 1, .. };
    }
    if train_n < 2 || train_n > n {
        return ScaleResult { ok: false, rc: 1, .. };
    }
    var mean = 0.0;
    var sd = 0.0;
    ml_scaler_core::train_mean_std(xs, train_n, mean, sd);
    if sd <= 1.0e-12 {
        return ScaleResult { ok: false, rc: 2, mean: mean, .. };
    }
    var out = ScaleResult { ok: true, rc: 0, mean: mean, std_dev: sd, .. };
    for i in 0..n {
        out.scaled[i] = (xs[i] - mean) / sd;
    }
    return out;
}
