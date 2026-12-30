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

fn set(mut p voidptr) {
	p = voidptr(2)
}

fn main() {
	mut xs := [voidptr(1)]!
	for mut x in xs {
		set(mut x)
	}
	println(num(xs[0]))
}
