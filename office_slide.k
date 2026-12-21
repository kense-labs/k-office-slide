namespace office_slide;

import std;
import .internal.office_slide_core;

struct SlideApplied {
    ok:           bool = false,
    rc:           i64  = 0,
    placeholders: i64  = 0,
    bg_luma:      i64  = 0,
    show_footer:  bool = false,
}

inline fn slide_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown_slide_master"; }
    if rc == 2 { return "invalid_background_luma"; }
    return "unknown_error";
}

inline fn apply_master(master_id: i64, override_bg: i64, hide_footer: bool) -> SlideApplied {
    let ph = office_slide_core::master_placeholders(master_id);
    if ph == 0 {
        return SlideApplied { ok: false, rc: 1, .. };
    }
    if override_bg < 0 || override_bg > 255 {
        return SlideApplied { ok: false, rc: 2, .. };
    }
    let master_bg = office_slide_core::master_default_bg(master_id);
    let bg = if override_bg > 0 { override_bg } else { master_bg };
    return SlideApplied { ok: true, rc: 0, placeholders: ph, bg_luma: bg, show_footer: !hide_footer && master_id != 1 };
}
