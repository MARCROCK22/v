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
	f := fn (mut items []&Item) {
		for mut item in items {
			old, step := item, 10
			item.n += step
			println(old.n)
		}
	}
	mut items := [&Item{
			n: 1
		}]
	f(mut items)
	println(items[0].n)
}
