namespace vision_descriptor;

import std;
import .internal.vision_descriptor_core;

struct BriefDesc {
    ok:       bool = false,
    rc:       i64  = 0,
    bits:     i64  = 0,
    popcount: i64  = 0,
}

inline fn descriptor_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid image dimensions (require >=3x3)"; }
    return "keypoint 3x3 patch exceeds image border";
}

inline fn describe_points(img: const i64[:], w: i64, h: i64, cx: i64, cy: i64) -> BriefDesc {
    if w < 3 || h < 3 || img.len != w * h {
        return BriefDesc { ok: false, rc: 1, .. };
    }
    if cx < 1 || cy < 1 || cx >= w - 1 || cy >= h - 1 {
        return BriefDesc { ok: false, rc: 2, .. };
    }
    let center = img[cy * w + cx];
    let drs = [-1, -1, -1, 0, 0, 1, 1, 1];
    let dcs = [-1, 0, 1, -1, 1, -1, 0, 1];
    var mask: i64 = 0;
    var pop:  i64 = 0;
    for k in 0..8 {
        let ni = (cy + drs[k]) * w + (cx + dcs[k]);
        let nb = if ni >= 0 && ni < img.len { img[ni] } else { 0 };
        let b = vision_descriptor_core::cmp_bit(nb, center, k);
        if b != 0 {
            mask = mask | b;
            pop += 1;
        }
    }
    return BriefDesc { ok: true, rc: 0, bits: mask, popcount: pop };
}
