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
	names := {
		'a': Version{1}
	}
	dump(names)
}
