fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) str() string {
	return show(v.n)
}

struct O {
	v V
}

fn main() {
	println(O{V{1}})
}
