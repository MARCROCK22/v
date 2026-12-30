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
	mut xs := [voidptr(1)]
	for i, mut x in xs {
		_ = i
		x = unsafe { nil }
	}
	println(num(xs[0]))
}
