struct Item {
	n int = 4
}

fn (a Item) + (b Item) Item {
	return Item{
		n: a.n + b.n
	}
}

fn count[T](_ T, list []Item) int {
	mut n := 0
	for x in list {
		if x == $zero(Item) {
			n++
		}
		if x in [$zero(Item), Item{9}] {
			n += 10
		}
	}
	return n
}

fn main() {
	println(count(1, [Item{}, Item{9}, Item{1}]))
}
