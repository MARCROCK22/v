fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn touch(mut v Version) {
	v = Version{2}
	dump(v)
}

fn main() {
	mut v := Version{1}
	touch(mut v)
}
