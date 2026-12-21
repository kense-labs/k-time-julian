namespace time_julian_core;
import std;

inline fn is_leap(y: i64) -> bool {
    return (y % 4 == 0 && y % 100 != 0) || (y % 400 == 0);
}

inline fn valid_civil(y: i64, m: i64, d: i64) -> bool {
    if m < 1 || m > 12 || d < 1 { return false; }
    var dim: i64 = 31;
    if m == 2 { dim = if is_leap(y) { 29 } else { 28 }; }
    else if m == 4 || m == 6 || m == 9 || m == 11 { dim = 30; }
    return d <= dim;
}

inline fn civil_to_jdn(y_in: i64, m: i64, d: i64) -> i64 {
    let y = if m <= 2 { y_in - 1 } else { y_in };
    let era = if y >= 0 { y / 400 } else { (y - 399) / 400 };
    let yoe = y - era * 400;
    let mp = if m > 2 { m - 3 } else { m + 9 };
    let doy = (153 * mp + 2) / 5 + d - 1;
    let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    let unix_days = era * 146097 + doe - 719468;
    return unix_days + 2440588;
}

inline fn jdn_to_civil(jdn: i64, y_out: i64&, m_out: i64&, d_out: i64&) {
    let z = jdn - 2440588 + 719468;
    let era = if z >= 0 { z / 146097 } else { (z - 146096) / 146097 };
    let doe = z - era * 146097;
    let yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365;
    let y = yoe + era * 400;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    d_out = doy - (153 * mp + 2) / 5 + 1;
    m_out = if mp < 10 { mp + 3 } else { mp - 9 };
    y_out = if m_out <= 2 { y + 1 } else { y };
}
