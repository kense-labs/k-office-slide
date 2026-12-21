namespace office_slide_core;

inline fn master_placeholders(master_id: i64) -> i64 {
    if master_id == 1 { return 2; } // title + subtitle
    if master_id == 2 { return 3; } // title + 2 columns
    if master_id == 3 { return 1; } // full canvas
    return 0;
}

inline fn master_default_bg(master_id: i64) -> i64 {
    if master_id == 1 { return 100; }
    if master_id == 2 { return 245; }
    return 255;
}
