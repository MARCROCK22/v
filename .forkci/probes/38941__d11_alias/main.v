fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

type Tag = Version

fn main() {
	a := Tag(Version{1})
	dump(a)
}
