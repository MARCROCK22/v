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

fn read(p &voidptr) string {
	return unsafe { num(*p) }
}

fn show(mut p voidptr) {
	println(read(&p))
	q := voidptr(&p)
	println(isnil(q))
	println(unsafe { num(*(&voidptr(q))) })
}

fn main() {
	mut p := voidptr(1)
	show(mut p)
}
