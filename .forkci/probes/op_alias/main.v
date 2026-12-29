fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

type W = V

fn (a W) == (b W) bool {
	return show(a.n) == show(b.n)
}

fn main() {
	println(W(V{1}) in [W(V{1})])
}
