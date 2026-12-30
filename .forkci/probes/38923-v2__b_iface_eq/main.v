fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

interface Any {
	n int
}

fn main() {
	x := Any(V{1})
	y := Any(V{1})
	println(x == y)
}
