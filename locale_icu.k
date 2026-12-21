namespace locale_icu;

import std;
import .internal.locale_icu_core;

struct IcuResult {
    ok:            bool = false,
    rc:            i64  = 0,
    category:      i64  = 2,
    used_fallback: bool = false,
}

inline fn icu_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_count_or_invalid_locale"; }
    return "unknown_error";
}

// locale_id: 0=en, 1=zh, 2=ar, >2 falls back to en(0)
inline fn localize(locale_id: i64, count: i64, has_zero: bool) -> IcuResult {
    if locale_id < 0 || count < 0 {
        return IcuResult { ok: false, rc: 1, .. };
    }
    let fb = locale_id > 2;
    let eff = if fb { 0 } else { locale_id };
    if count == 0 && has_zero {
        return IcuResult { ok: true, rc: 0, category: 0, used_fallback: fb };
    }
    let cat = locale_icu_core::icu_category(eff, count, false);
    return IcuResult { ok: true, rc: 0, category: cat, used_fallback: fb };
}
