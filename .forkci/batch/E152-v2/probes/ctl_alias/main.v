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

type Handle = voidptr

fn set(mut p Handle, other Handle) {
	p = other
}

fn clear(mut p Handle) {
	p = Handle(unsafe { nil })
}

fn main() {
	mut p := Handle(1)
	set(mut p, Handle(2))
	println(num(p))
	clear(mut p)
	println(num(p))
}
