import std;
import vision_descriptor from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let img = [
        5, 5, 5, 5,
        5, 1, 9, 5,
        5, 5, 5, 5,
        5, 5, 5, 5,
    ];
    for cx in 0..4 {
        for cy in 0..4 {
            let res = vision_descriptor::describe_points(img[..], 4, 4, cx, cy);
            let expected = cx >= 1 && cx <= 2 && cy >= 1 && cy <= 2;
            let post = if expected {
                res.rc == 0 && res.bits >= 0 && res.bits <= 255 && res.popcount >= 0 && res.popcount <= 8
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
