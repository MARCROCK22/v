fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

struct Release {
	Version
	name string
}

fn main() {
	r := Release{Version{1}, 'x'}
	dump(r)
}
