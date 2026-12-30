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

fn retarget(mut p &Item, other &Item) &Item {
	f := fn [mut p, other] () &Item {
		old, _ := p, 1
		p = unsafe { other }
		return old
	}
	return f()
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut p := unsafe { a }
	old := retarget(mut p, b)
	println(voidptr(old) == voidptr(a))
	println(old.n)
}
