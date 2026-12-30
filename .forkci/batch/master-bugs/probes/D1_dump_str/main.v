struct Version {
	n int
}

fn show[T](value T) string {
	return 'v${value}'
}

fn (v Version) str() string {
	return show(v.n)
}

fn main() {
	dump(Version{1})
}
