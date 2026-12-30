module shape

pub const len = 5

pub fn contains(s string) string { return 'm_contains ' + s }
pub fn starts_with(s string) string { return 'm_starts_with ' + s }
pub fn ends_with(s string) string { return 'm_ends_with ' + s }
pub fn index(s string) string { return 'm_index ' + s }
pub fn split(s string) string { return 'm_split ' + s }
pub fn replace(a string, b string) string { return 'm_replace ' + a + b }
pub fn trim(s string) string { return 'm_trim ' + s }
pub fn all_after(s string) string { return 'm_all_after ' + s }
pub fn to_upper() string { return 'm_to_upper' }
pub fn trim_space() string { return 'm_trim_space' }
pub fn substr(a int, b int) string { return 'm_substr ${a} ${b}' }
pub fn int() string { return 'm_int' }
pub fn reverse() string { return 'm_reverse' }
