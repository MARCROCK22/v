struct Item {
	n int = 4
}

fn (a Item) + (b Item) Item {
	return Item{
		n: a.n + b.n
	}
}

fn total[T](list []T) int {
	mut sum := Item{5}
	for _ in list {
		sum += $zero(Item)
	}
	return sum.n
}

fn main() {
	println(total([1, 2]))
}
