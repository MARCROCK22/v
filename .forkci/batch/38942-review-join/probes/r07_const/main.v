fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

const first = dump(Version{1})

fn main() {
	println(first.n)
}
