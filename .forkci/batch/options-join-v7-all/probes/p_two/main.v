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

fn swap(mut a voidptr, mut b voidptr) {
	t := a
	a = b
	b = t
}

fn main() {
	mut a := voidptr(1)
	mut b := voidptr(2)
	swap(mut a, mut b)
	println(num(a))
	println(num(b))
}
