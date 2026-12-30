fn num(v voidptr) string {
	return '${u64(v)}'
}

struct Item {
	x int
	n int
}

struct Box {
mut:
	p voidptr
}

fn C.memset(voidptr, int, usize) voidptr

fn clear(mut p voidptr, n int) {
	unsafe { C.memset(p, 0, usize(n)) }
}

fn main() {
	mut list := [u8(1), 2, 3]
	mut p := list.data
	clear(mut p, 2)
	println(list)
}
