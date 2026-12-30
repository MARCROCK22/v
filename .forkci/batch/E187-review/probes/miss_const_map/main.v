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

const items = map[string]Item{}

fn main() {
	println(same(1))
	println(items['a'].size)
}
