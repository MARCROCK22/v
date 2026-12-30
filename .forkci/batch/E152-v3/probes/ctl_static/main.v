fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

@[unsafe]
fn next() voidptr {
	mut static l := [0, 0]!
	l[0]++
	return unsafe { voidptr(l) }
}

fn main() {
	a := unsafe { next() }
	b := unsafe { next() }
	println(read(a))
	println(a == b)
}
