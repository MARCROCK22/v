fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn unused() {
	dump(Version{1})
}

fn main() {
	println(Version{1}.n)
}
