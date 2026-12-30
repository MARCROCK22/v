import m

struct Item {
	n int
}

fn (item &Item) twice() int {
	return item.n * 2
}

const limit = Item{
	n: 4
}

fn main() {
	println(m.get())
	println(limit.twice())
	println(limit.n)
}
