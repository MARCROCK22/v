fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	mut l := [1, 2]!
	q := unsafe { voidptr(l) }
	l[0] = 3
	println(read(q))
	mut w := unsafe { &int(l) }
	unsafe {
		w[1] = 4
	}
	println(l)
	println(q == voidptr(&l[0]))
}
