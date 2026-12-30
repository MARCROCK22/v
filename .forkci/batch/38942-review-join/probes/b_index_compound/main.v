fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct Bag {
mut:
	s int
}

fn (b Bag) [] (i int) int {
	return show(b.s + i).all_after(' ').int()
}

fn (mut b Bag) []= (i int, v int) {
	b.s = show(i + v).all_after(' ').int()
}

fn main() {
	mut x := Bag{}
	x[1] += 2
	println(x.s)
}
