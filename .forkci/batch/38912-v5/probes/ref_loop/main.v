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
	mut items := [a, b]
	for mut item in items {
		old, step := item, 1
		println(voidptr(old) == voidptr(a) || voidptr(old) == voidptr(b))
		println(step)
	}
}
