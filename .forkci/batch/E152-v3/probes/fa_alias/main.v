fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

type Row = [2]int

fn run(mut p voidptr) {
	mut l := Row([1, 2]!)
	p = unsafe { voidptr(l) }
	l[0] = 3
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
