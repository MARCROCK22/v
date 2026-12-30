fn same(value string) string {
	return value
}
interface Named {
	str() string
}
struct Version {
	n int
}
fn (v Version) str() string {
	return same('v1')
}
fn main() {
	panic(Named(Version{1}))
}
