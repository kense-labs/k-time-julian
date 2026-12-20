import std;
import time_julian from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let ys:     i64[16]  = [1970, 2000, 2000, 2024, 2024, 1969, 1999, 2025, 1900, 2023, 2024, 2024, 2024, 2024, 2024, 2024];
    let ms:     i64[16]  = [1, 1, 2, 2, 12, 12, 12, 3, 2, 2, 2, 4, 6, 0, 13, 5];
    let ds:     i64[16]  = [1, 1, 29, 29, 31, 31, 31, 1, 29, 29, 30, 31, 31, 1, 1, 0];
    let ok_exp: bool[16] = [true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false];
    for i in 16 {
        var jdn: i64 = 0;
        let rc = time_julian::to_julian(ys[i], ms[i], ds[i], jdn);
        var post = true;
        if ok_exp[i] {
            var c = time_julian::CivilDate { .. };
            if rc != 0 || time_julian::from_julian(jdn, c) != 0 { post = false; }
            if c.year != ys[i] || c.month != ms[i] || c.day != ds[i] { post = false; }
        } else {
            if rc == 0 || jdn != 0 { post = false; }
        }
        law(k, ok_exp[i], rc == 0, post);
        k += 1;
    }
}
