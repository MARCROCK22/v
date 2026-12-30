struct Item {
	n int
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
	println(biggest(Item{1}, Item{4}).n)
}
