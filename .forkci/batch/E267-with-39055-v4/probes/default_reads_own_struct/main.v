struct Item {
	size int = if item := known()['a'] { item.size } else { same(3) }
}

fn known() map[string]Item {
	return map[string]Item{}
}

fn same[T](value T) T {
	return value
}

fn main() {
	println(Item{}.size)
}
