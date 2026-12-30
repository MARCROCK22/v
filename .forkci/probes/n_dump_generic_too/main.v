fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) str() string {
	return show(v.n)
}

fn main() {
	dump(V{1})
	println(show('x'))
}
