fn same[T](value T) T {
	return value
}
struct Version {
	n int
}

fn (v Version) str() string {
	return same('v${v.n}')
}
fn fail() !int {
	return error('no')
}

fn main() {
	n := fail() or { panic(Version{4}) }
	println(n)
}
