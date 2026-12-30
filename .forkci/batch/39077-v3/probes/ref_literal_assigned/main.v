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
		mut old, mut k := p, 1
		old, k = p, 2
		p = unsafe { other }
		if k != 2 {
			return other
		}
		return old
	}
	old := retarget(mut p, b)
	println(voidptr(old) == voidptr(a))
	println(voidptr(p) == voidptr(b))
	println(old.n)
}
