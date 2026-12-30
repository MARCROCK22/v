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

fn main() {
	run := fn (mut p voidptr, other voidptr) {
		p = other
	}
	mut p := voidptr(1)
	run(mut p, voidptr(2))
	println(num(p))
}
