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

fn three() int {
	return 3
}

fn run(mut p voidptr) {
	p = voidptr(three)
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(p == voidptr(three))
}
