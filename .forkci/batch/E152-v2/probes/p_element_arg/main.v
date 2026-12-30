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

fn set(mut p voidptr) {
	p = voidptr(2)
}

fn main() {
	mut list := [voidptr(1), voidptr(3)]
	set(mut list[1])
	println(num(list[0]))
	println(num(list[1]))
}
