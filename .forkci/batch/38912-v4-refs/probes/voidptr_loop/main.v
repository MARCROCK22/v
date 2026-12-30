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
	mut items := [voidptr(&x)]
	for mut item in items {
		old, _ := item, 1
		item = unsafe { nil }
		println(old == voidptr(&x))
	}
	println(items[0] == unsafe { nil })
}
