fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

type Any = Version | int

fn main() {
	a := Any(Version{1})
	dump(a)
}
