struct Item {
	n int = 4
}

fn (a Item) + (b Item) Item {
	return Item{
		n: a.n + b.n
	}
}

const n = $zero(Item).n
const sum = $zero(Item) + Item{1}

fn main() {
	println(n)
	println(sum.n)
}
