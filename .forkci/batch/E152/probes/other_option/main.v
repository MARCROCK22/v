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
	mut o := ?voidptr(voidptr(1))
	if mut p := o {
		p = voidptr(2)
	}
	println(num(o or { voidptr(9) }))
}
