fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	mut x := 1
	mut list := [voidptr(1), voidptr(2)]!
	for mut p in list {
		p = &x
	}
	x = 4
	println(read(list[0]))
	println(read(list[1]))
}
