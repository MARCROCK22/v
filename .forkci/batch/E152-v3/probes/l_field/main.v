fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

struct Box {
mut:
	list []voidptr
}

fn main() {
	mut x := 1
	mut b := Box{
		list: [voidptr(1), voidptr(2)]
	}
	for mut p in b.list {
		p = &x
	}
	x = 4
	println(read(b.list[1]))
}
