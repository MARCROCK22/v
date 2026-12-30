fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn main() {
	f := fn () int {
		return dump(Version{1}).n
	}
	println(f())
}
