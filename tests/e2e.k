import std;
import time_julian from "..";

fn main() {
    var jdn: i64 = 0;
    // 01: 1970-01-01 = JDN 2440588, 2000-01-01 = JDN 2451545
    assert(time_julian::to_julian(1970, 1, 1, jdn) == 0 && jdn == 2440588 && time_julian::to_mjd(jdn) == 40587);
    assert(time_julian::to_julian(2000, 1, 1, jdn) == 0 && jdn == 2451545);
    var c = time_julian::CivilDate { .. };
    assert(time_julian::from_julian(2451545, c) == 0 && c.year == 2000 && c.month == 1 && c.day == 1);

    // 02: 1900-02-29 rejected
    let rc_bad = time_julian::to_julian(1900, 2, 29, jdn);
    assert(rc_bad == 1 && time_julian::julian_diagnostic(rc_bad) == "invalid gregorian civil date");

    // 03: 2024-02-29 leap roundtrip
    assert(time_julian::to_julian(2024, 2, 29, jdn) == 0);
    assert(time_julian::from_julian(jdn, c) == 0 && c.year == 2024 && c.month == 2 && c.day == 29);
    print("E2E OK");
}
