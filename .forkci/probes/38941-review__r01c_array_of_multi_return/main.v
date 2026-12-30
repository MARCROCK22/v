fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn pair() (Version, int) {
	return Version{1}, 2
}

fn main() {
	xs := [pair(), pair()]
	dump(xs)
}
