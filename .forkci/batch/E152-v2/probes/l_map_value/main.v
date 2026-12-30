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
	mut xs := {
		'k': voidptr(1)
	}
	for _, mut x in xs {
		x = voidptr(2)
	}
	println(num(xs['k']))
}
