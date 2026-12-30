fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

struct Box {
	p voidptr
}

fn make(p voidptr) Box {
	return Box{p}
}

fn main() {
	mut l := [1, 2]!
	b := Box{unsafe { voidptr(l) }}
	c := make(unsafe { voidptr(l) })
	l[0] = 3
	println(read(b.p))
	println(read(c.p))
}
