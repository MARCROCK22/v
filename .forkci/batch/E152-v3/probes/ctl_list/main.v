fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	mut l := [1, 2]!
	mut m := [5, 6]!
	mut ps := []voidptr{}
	ps << unsafe { voidptr(l) }
	ps << unsafe { voidptr(m) }
	l[0] = 3
	m[0]++
	for p in ps {
		println(read(p))
	}
	println(l)
	println(m)
}
