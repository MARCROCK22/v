fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

struct Holder {
	version Version = dump(Version{1})
}

fn main() {
	println(Holder{}.version.n)
}
