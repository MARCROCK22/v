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

fn keep[T](mut p &T, other &T) &T {
	old, _ := p, 1
	p = unsafe { other }
	return old
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut p := unsafe { a }
	old := keep[Item](mut p, b)
	println(voidptr(old) == voidptr(a))
	println(voidptr(p) == voidptr(b))
	println(old.n)
}
