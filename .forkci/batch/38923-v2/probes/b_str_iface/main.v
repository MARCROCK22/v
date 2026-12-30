fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) str() string {
	return show(v.n)
}

interface Any {
	n int
}

fn main() {
	println(Any(V{1}))
}
