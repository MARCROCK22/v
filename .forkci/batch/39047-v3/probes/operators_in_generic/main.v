struct Item {
	n int = 4
}

fn (a Item) + (b Item) Item {
	return Item{
		n: a.n + b.n
	}
}

fn (a Item) show() string {
	return 'item ${a.n}'
}

fn run[T](_ T) {
	x := Item{}
	println($zero(Item) == x)
	sum := $zero(Item) + x
	println(sum.n)
	println($zero(Item).n)
	println($zero(Item).show())
}

fn main() {
	run(1)
}
