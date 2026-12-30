fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

interface Named {
	n int
}

fn main() {
	a := Named(Version{1})
	dump(a)
}
