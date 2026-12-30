fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

type W = V

fn (a W) < (b W) bool {
	return show(a.n) < show(b.n)
}

fn main() {
	mut v := [W(V{2}), W(V{1})]
	v.sort()
	println(v.map(it.n))
}
