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

fn keep(p voidptr) voidptr {
	return p
}

fn set(mut p voidptr) {
	mut q := voidptr(4)
	r := keep(voidptr(&q))
	q = voidptr(5)
	_ = r
	p = q
}

fn main() {
	mut p := voidptr(1)
	set(mut p)
	println(num(p))
}
