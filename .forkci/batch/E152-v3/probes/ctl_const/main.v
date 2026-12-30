fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

const table = [1, 2]!

fn get() voidptr {
	return unsafe { voidptr(table) }
}

fn main() {
	println(read(get()))
	println(table)
}
