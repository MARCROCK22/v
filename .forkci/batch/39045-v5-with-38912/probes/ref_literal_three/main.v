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
	retarget := fn (mut p &Item, other &Item) &Item {
		old, x, y := p, 1, p
		p = unsafe { other }
		if x != 1 || voidptr(y) != voidptr(old) {
			return other
		}
		return old
	}
	old := retarget(mut p, b)
	println(voidptr(old) == voidptr(a))
	println(voidptr(p) == voidptr(b))
	println(old.n)
}
