struct Item {
	n int = 4
}

fn (a Item) + (b Item) Item {
	return Item{
		n: a.n + b.n
	}
}

fn main() {
	mut sum := Item{5}
	sum += $zero(Item)
	println(sum.n)
}
