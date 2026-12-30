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
	retarget := fn (mut p &Item) &Item {
		f := fn [mut p] () &Item {
			old, _ := p, 1
			return old
		}
		return f()
	}
	old := retarget(mut p)
	println(voidptr(old) == voidptr(a))
	println(old.n)
}
