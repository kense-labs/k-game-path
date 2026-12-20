import std;
import game_path from "..";

fn main() {
    let xs: i64[4] = [0, 5, 10, 15];
    let ys: i64[4] = [0, 0, 0, 0];
    let r = game_path::smooth_path(xs[..], ys[..], 4);
    assert(r.ok && r.kept_points == 2);

    let e = game_path::smooth_path(xs[..], ys[..], 1);
    assert(!e.ok && e.rc == 1);
    assert(game_path::path_diagnostic(e.rc) == "invalid_waypoint_array");
    print("E2E OK");
}
