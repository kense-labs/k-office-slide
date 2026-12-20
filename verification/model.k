import std;
import office_slide from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mid in 0..4 {
        for bg_i in 0..3 {
            for hf in 0..2 {
                let bg = if bg_i == 0 { -1 } else if bg_i == 1 { 0 } else { 120 };
                let exp = mid >= 1 && mid <= 3 && bg >= 0 && bg <= 255;
                let r = office_slide::apply_master(mid, bg, hf == 1);
                let def_bg = if mid == 1 { 100 } else if mid == 2 { 245 } else { 255 };
                let ebg = if bg > 0 { bg } else { def_bg };
                let post = if exp {
                    r.rc == 0 && r.bg_luma == ebg && r.placeholders >= 1 && r.show_footer == (hf == 0 && mid != 1)
                } else {
                    r.rc > 0 && r.placeholders == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
