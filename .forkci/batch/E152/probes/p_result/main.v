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

fn set(mut p voidptr, ok bool) !int {
	if !ok {
		return error('no')
	}
	p = voidptr(2)
	return 5
}

fn main() {
	mut p := voidptr(1)
	println(set(mut p, false) or { -1 })
	println(num(p))
	println(set(mut p, true) or { -1 })
	println(num(p))
}
