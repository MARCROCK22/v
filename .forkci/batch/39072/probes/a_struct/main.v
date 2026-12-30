type Items = []Item

struct Item {
	size int
}

fn (i Item) next() int {
	return i.size + 1
}

fn (a Item) + (b Item) Item {
	return Item{a.size + b.size}
}

fn main() {
	mut a := Items([Item{3}, Item{4}])
	println(a.last().size + 1)
	println(a.last().next())
	println((a.first() + a.last()).size)
	println(a.reverse()[0].size + 1)
}
