fn num(v voidptr) string {
	return '${u64(v)}'
}

struct Item {
	x int
	n int
}

struct Box {
mut:
	p voidptr
}

fn main() {
	mut xs := [voidptr(1)]!
	for mut x in xs {
		old, n1 := x, 1
		x = voidptr(2)
		println(num(old))
		println(n1)
	}
	println(num(xs[0]))
}
