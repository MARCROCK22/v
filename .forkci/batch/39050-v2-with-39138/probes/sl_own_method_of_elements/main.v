fn same[T](x T) T {
	return x
}

struct Item {
	n int
}

fn (i Item) text() string {
	return 'i${i.n}'
}

fn main() {
	a := [Item{1}, Item{2}]
	println(same(a)[1..][0].text())
	println(same(a)[0..2].map(it.text()).join('-'))
}
