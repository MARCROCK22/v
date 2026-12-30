fn same(value string) string {
	return value
}
struct Version {
	n int
}
fn (v Version) str() string {
	return same('v1')
}
fn find(ok bool) ?Version {
	if !ok {
		return none
	}
	return Version{1}
}
fn main() {
	panic(find(true) or { Version{2} })
}
