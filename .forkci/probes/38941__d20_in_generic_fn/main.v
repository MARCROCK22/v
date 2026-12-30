fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn log[T](value T) {
	dump(value)
}

fn main() {
	log(Version{1})
}
