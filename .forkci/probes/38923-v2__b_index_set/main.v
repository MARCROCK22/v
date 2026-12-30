fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct Bag {
mut:
	s string
}

fn (mut b Bag) []= (i int, v int) {
	b.s += show(i + v)
}

fn main() {
	mut x := Bag{}
	x[1] = 2
	println(x.s)
}
