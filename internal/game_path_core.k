namespace game_path_core;

import std;

inline fn is_collinear(x0: i64, y0: i64, x1: i64, y1: i64, x2: i64, y2: i64) -> bool {
    return (x1 - x0) * (y2 - y0) == (y1 - y0) * (x2 - x0);
}
