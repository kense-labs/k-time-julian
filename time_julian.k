namespace time_julian;
import std;
import .internal.time_julian_core;

struct CivilDate {
    year:  i64 = 1970,
    month: i64 = 1,
    day:   i64 = 1,
}

inline fn julian_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid gregorian civil date";
}

inline fn to_julian(year: i64, month: i64, day: i64, jdn: i64&) -> i64 {
    jdn = 0;
    if !time_julian_core::valid_civil(year, month, day) {
        return 1;
    }
    jdn = time_julian_core::civil_to_jdn(year, month, day);
    return 0;
}

inline fn from_julian(jdn: i64, out: CivilDate&) -> i64 {
    var y: i64 = 0; var m: i64 = 0; var d: i64 = 0;
    time_julian_core::jdn_to_civil(jdn, y, m, d);
    out = CivilDate { year: y, month: m, day: d };
    return 0;
}

inline fn to_mjd(jdn: i64) -> i64 {
    return jdn - 2400001;
}
