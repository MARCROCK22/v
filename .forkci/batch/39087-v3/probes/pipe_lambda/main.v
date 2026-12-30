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
			n: 2
		}, &Item{
			n: 1
		}]
	items.sort_with_compare(|x, y| x.n - y.n)
	println(items.map(it.n))
}
