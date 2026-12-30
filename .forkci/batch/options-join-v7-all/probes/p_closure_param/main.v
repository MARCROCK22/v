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
	other := voidptr(2)
	run := fn [other] (mut p voidptr) {
		p = other
	}
	mut p := voidptr(1)
	run(mut p)
	println(num(p))
}
