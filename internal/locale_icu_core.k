namespace locale_icu_core;

// category: 0=zero, 1=one, 2=other
inline fn icu_category(locale_id: i64, count: i64, has_zero: bool) -> i64 {
    if count == 0 && has_zero { return 0; }
    if locale_id == 0 && count == 1 { return 1; }
    return 2;
}
