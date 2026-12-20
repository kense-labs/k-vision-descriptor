import std;
import vision_descriptor from "..";

fn main() {
    let img = [
        10, 10, 10,
        10, 5, 10,
        10, 10, 10,
    ];
    let r = vision_descriptor::describe_points(img[..], 3, 3, 1, 1);
    assert(r.ok && r.bits == 255 && r.popcount == 8);

    let oob = vision_descriptor::describe_points(img[..], 3, 3, 0, 1);
    assert(!oob.ok && oob.rc == 2);
    assert(vision_descriptor::descriptor_diagnostic(oob.rc) == "keypoint 3x3 patch exceeds image border");

    let b1 = vision_descriptor::describe_points(img[..], 2, 2, 1, 1);
    assert(!b1.ok && b1.rc == 1);
    assert(vision_descriptor::descriptor_diagnostic(0) == "ok");
    assert(vision_descriptor::descriptor_diagnostic(1) == "invalid image dimensions (require >=3x3)");
    print("E2E OK");
}
