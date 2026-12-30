fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

type Val = V | string

fn main() {
	x := Val(V{1})
	y := Val(V{1})
	println(x == y)
}
