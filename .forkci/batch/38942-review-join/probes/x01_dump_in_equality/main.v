fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn (a Version) == (b Version) bool {
	dump(a)
	return a.n == b.n
}

fn main() {
	println(Version{1} in [Version{1}])
}
