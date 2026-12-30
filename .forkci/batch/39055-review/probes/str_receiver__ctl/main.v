fn same(value string) string {
	return value
}
struct Version {
	n int
}
fn (v Version) str() string {
	return same('v1')
}
fn main() {
	v := [Version{1}]
	println(v.str().to_upper())
}
