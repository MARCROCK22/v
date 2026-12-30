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
	swap := fn (mut p &Item, mut q &Item) {
		p, q = q, p
	}
	swap(mut p, mut q)
	println(p.n)
	println(q.n)
	println(voidptr(p) == voidptr(b))
}
