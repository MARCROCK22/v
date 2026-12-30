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

fn run(mut p voidptr) {
	p = &Item{
		x: 3
		n: 4
	}
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	item := unsafe { &Item(p) }
	println(item.x)
	println(item.n)
}
