struct Item {
mut:
	n int
}

fn (i &Item) twice() int {
	return i.n * 2
}

fn number(i &Item) int {
	return i.n
}

fn same(i &Item) &Item {
	return unsafe { i }
}

fn main() {
	x := 5
	y := 6
	mut p := voidptr(&x)
	retarget := fn (mut p voidptr, other voidptr) voidptr {
		old, _ := p, 1
		p = other
		return old
	}
	old := retarget(mut p, voidptr(&y))
	println(old == voidptr(&x))
	println(p == voidptr(&y))
}
