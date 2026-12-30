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
	mut x := []Named{}
	x << V{1}
	for y in x {
		println(y.text())
	}
}
