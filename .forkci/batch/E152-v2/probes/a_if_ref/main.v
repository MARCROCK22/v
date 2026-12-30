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

fn run(mut p voidptr, i &Item) {
	if i.n > 0 {
		p = &i.n
	}
}

fn main() {
	item := &Item{
		x: 3
		n: 4
	}
	list := [1, 2, 3]
	_ = item
	_ = list
	mut p := voidptr(1)
	run(mut p, item)
	println(p == voidptr(&item.n))
}
