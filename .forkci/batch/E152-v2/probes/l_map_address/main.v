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
	n := 5
	mut xs := {
		'k': voidptr(1)
	}
	for _, mut x in xs {
		x = &n
	}
	println(xs['k'] == voidptr(&n))
}
