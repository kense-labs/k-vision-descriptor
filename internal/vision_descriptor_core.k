namespace vision_descriptor_core;

import std;

inline fn cmp_bit(a: i64, b: i64, shift: i64) -> i64 {
    return if a > b { 1 << shift } else { 0 };
}
