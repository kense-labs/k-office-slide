import std;
import office_slide from "..";

fn main() {
    let r = office_slide::apply_master(2, 180, false);
    assert(r.ok && r.placeholders == 3 && r.bg_luma == 180 && r.show_footer);

    let bad = office_slide::apply_master(9, 0, false);
    assert(!bad.ok && bad.rc == 1);
    assert(office_slide::slide_diagnostic(bad.rc) == "unknown_slide_master");

    let title = office_slide::apply_master(1, 0, false);
    assert(title.ok && title.bg_luma == 100 && !title.show_footer);
    assert(office_slide::slide_diagnostic(0) == "ok");
    assert(office_slide::slide_diagnostic(1) == "unknown_slide_master");
    assert(office_slide::slide_diagnostic(2) == "invalid_background_luma");
    assert(office_slide::slide_diagnostic(99) == "unknown_error");
    let cov_r_1 = office_slide::apply_master(2, -1, false);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    let cov_m3 = office_slide::apply_master(3, 0, false);
    assert(cov_m3.ok && cov_m3.placeholders == 1 && cov_m3.bg_luma == 255);
    print("E2E OK");
}
