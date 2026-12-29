fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

type S = V | string

fn main() {
	println(S(V{1}) == S(V{1}))
}
