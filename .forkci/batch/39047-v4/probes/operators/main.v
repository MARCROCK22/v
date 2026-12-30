struct Item {
	n    int = 4
	name string
}

fn (a Item) + (b Item) Item {
	return Item{
		n: a.n + b.n
	}
}

fn (a Item) < (b Item) bool {
	return a.n < b.n
}

fn main() {
	x := Item{
		n: 5
	}
	println($zero(Item) == x)
	println(x != $zero(Item))
	println($zero(Item) == Item{})
	sum := $zero(Item) + x
	println(sum.n)
	println($zero(Item) < x)
}
