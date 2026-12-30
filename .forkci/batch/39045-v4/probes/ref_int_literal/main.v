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
	mut p := unsafe { &x }
	retarget := fn (mut p &int, other &int) &int {
		old, _ := p, 1
		p = unsafe { other }
		return old
	}
	old := retarget(mut p, &y)
	println(*old)
	println(*p)
}
