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
	x := 3
	mut p := voidptr(1)
	p = &x
	println(p == voidptr(&x))
	p = unsafe { nil }
	println(isnil(p))
	mut q := voidptr(&p)
	q = p
	println(isnil(q))
}
