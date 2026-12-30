fn same[T](value T) T {
	return value
}
struct Version {
	n int
}

fn (v Version) str() string {
	return same('v${v.n}')
}
fn main() {
	panic([Version{1}, Version{2}])
}
