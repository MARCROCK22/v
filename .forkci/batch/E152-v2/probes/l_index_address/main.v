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
	n := 5
	mut xs := [voidptr(1)]
	for i, mut x in xs {
		_ = i
		x = &n
	}
	println(xs[0] == voidptr(&n))
}
