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

fn set[T](mut p T, other T) {
	p = other
}

fn main() {
	mut p := voidptr(1)
	set(mut p, voidptr(2))
	println(num(p))
}
