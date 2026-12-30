struct Box[T] {
	value T
}

fn (b Box[T]) text() string {
	return 'box ${b.value}'
}

fn same[T](value T) T {
	return value
}

struct Item {
	size int = Box{value: 4}.value
}

fn main() {
	println(same(1))
	list := map[string]map[string]Item{}
	println(list['a']['b'].size)
}
