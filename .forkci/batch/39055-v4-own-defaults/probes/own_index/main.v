const known = {
	'a': Item{
		size: 5
	}
}

struct Item {
	size int = known['a'].size
}

fn main() {
	println(Item{}.size)
}
