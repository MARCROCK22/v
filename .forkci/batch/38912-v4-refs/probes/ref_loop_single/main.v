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
	mut items := [&Item{
			n: 1
		}]
	for mut item in items {
		old := item
		item.n += 10
		println(old.n)
	}
}
