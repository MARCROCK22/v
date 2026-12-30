const known = {
	'a': Item{
		size: 5
	}
}

struct Item {
	size int = fn () int {
		return known['a'].size
	}()
}

fn main() {
	println(Item{}.size)
}
