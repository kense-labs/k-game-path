import std;
import game_path from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xs:   i64[4] = [0, 5, 10, 15];
    let flat: i64[4] = [0, 0, 0, 0];
    let bent: i64[4] = [0, 5, 0, 5];
    for n in 0..5 {
        for kind in 0..2 {
            let res = if kind == 0 {
                game_path::smooth_path(xs[..], flat[..], n)
            } else {
                game_path::smooth_path(xs[..], bent[..], n)
            };
            let exp = n >= 2;
            let exp_k = if kind == 0 { 2 } else { n };
            let post = if exp {
                res.rc == 0 && res.kept_points == exp_k && res.kept_points <= n
            } else {
                res.rc > 0 && res.kept_points == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
