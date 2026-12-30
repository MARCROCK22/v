struct Item {
	n int
}

fn (a Item) < (b Item) bool {
	return a.n < b.n
}

fn biggest[T](list ...T) T {
	mut best := list[0]
	for x in list {
		if best < x {
			best = x
		}
	}
	return best
}

fn main() {
	println(biggest(1, 3, 2))
	println(biggest('a', 'c'))
	println(biggest(Item{1}, Item{4}).n)
}
