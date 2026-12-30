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
	println('n ${dump(Version{1}).n}')
}
