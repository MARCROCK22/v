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
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut p := unsafe { a }
	mut q := unsafe { b }
	p, q = q, p
	x, y := q, p
	println(x.n)
	println(y.n)
	println(voidptr(x) == voidptr(a))
}
