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

fn set(mut p &Item, other &Item) {
	unsafe {
		p = other
	}
}

fn main() {
	mut p := &Item{
		n: 1
	}
	q := &Item{
		n: 2
	}
	set(mut p, q)
	println(p.n)
}
