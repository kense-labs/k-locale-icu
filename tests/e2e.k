import std;
import locale_icu from "..";

fn main() {
    let z = locale_icu::localize(0, 0, true);
    assert(z.ok && z.category == 0 && !z.used_fallback);

    let bad = locale_icu::localize(0, -1, true);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_icu::icu_diagnostic(bad.rc) == "negative_count_or_invalid_locale");

    let fb = locale_icu::localize(9, 1, false);
    assert(fb.ok && fb.used_fallback && fb.category == 1);
    print("E2E OK");
}
