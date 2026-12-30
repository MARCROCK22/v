fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	mut l := [1, 2]!
	f := fn [mut l] (mut q voidptr) {
		q = unsafe { voidptr(l) }
		println(read(q))
		q = unsafe { nil }
	}
	f(mut p)
	println(isnil(p))
	l[0] = 2
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
