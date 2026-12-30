fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn get() !Version {
	return Version{1}
}

fn main() {
	x := dump(get() or { Version{2} })
	println(x.n)
}
