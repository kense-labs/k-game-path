namespace game_path;

import std;
import .internal.game_path_core;

struct SmoothResult {
    ok:           bool = false,
    rc:           i64  = 0,
    input_points: i64  = 0,
    kept_points:  i64  = 0,
}

inline fn path_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_waypoint_array"; }
    return "unknown_error";
}

inline fn smooth_path(xs: const i64[:], ys: const i64[:], n: i64) -> SmoothResult {
    if n < 2 || n > 32 || xs.len < n || ys.len < n {
        return SmoothResult { ok: false, rc: 1, .. };
    }
    var kept: i64 = 2;
    for i in 1..(n - 1) {
        if !game_path_core::is_collinear(xs[i - 1], ys[i - 1], xs[i], ys[i], xs[i + 1], ys[i + 1]) {
            kept += 1;
        }
    }
    return SmoothResult { ok: true, rc: 0, input_points: n, kept_points: kept };
}
