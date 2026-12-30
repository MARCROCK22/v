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

fn run(mut p voidptr, i []int) {
	p = unsafe { &i[1] }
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
	run(mut p, list)
	println(p == unsafe { voidptr(&list[1]) })
}
