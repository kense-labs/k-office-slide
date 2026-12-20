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
    print("E2E OK");
}
