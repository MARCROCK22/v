fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut list []voidptr) {
	mut sum := 0
	for i, mut p in list {
		mut x := i + 1
		p = &x
		x = x * 10
		sum += read(p)
		p = unsafe { nil }
	}
	println(sum)
}

fn main() {
	mut list := [voidptr(1), voidptr(2)]
	run(mut list)
	println(isnil(list[0]) && isnil(list[1]))
}
