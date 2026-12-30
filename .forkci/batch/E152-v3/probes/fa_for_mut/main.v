fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut list []voidptr) {
	for i, mut p in list {
		mut l := [i, i]!
		p = unsafe { voidptr(l) }
		l[0] += 4
		println(read(p))
		p = unsafe { nil }
	}
}

fn main() {
	mut list := [voidptr(1), voidptr(2)]
	run(mut list)
	println(list.all(isnil(it)))
}
