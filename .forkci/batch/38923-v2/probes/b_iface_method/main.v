fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

interface Named {
	text() string
}

fn (v V) text() string {
	return show(v.n)
}

fn main() {
	x := Named(V{1})
	println(x.text())
}
