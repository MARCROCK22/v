fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set(mut p voidptr, other voidptr) {
	p = other
}

fn main() {
	mut x := 5
	mut list := [voidptr(1), voidptr(2)]
	for mut p in list {
		set(mut p, &x)
	}
	x = 6
	println(read(list[0]))
	println(read(list[1]))
}
