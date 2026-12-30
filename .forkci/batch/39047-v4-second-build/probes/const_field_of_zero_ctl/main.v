struct Item {
	n int = 4
}

fn (a Item) + (b Item) Item {
	return Item{
		n: a.n + b.n
	}
}

const n = Item{}.n
const sum = Item{} + Item{1}

fn main() {
	println(n)
	println(sum.n)
}
