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

fn both(mut p &Item, mut q &Item) bool {
	x, y := q, p
	return voidptr(x) == voidptr(q) && voidptr(y) == voidptr(p) && voidptr(x) != voidptr(y)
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
	println(both(mut p, mut q))
}
