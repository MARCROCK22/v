struct Box[T] {
	value T
}

fn (b Box[T]) text() string {
	return 'box ${b.value}'
}

fn same[T](value T) T {
	return value
}

fn read[T](b Box[T]) T {
	return b.value
}

struct Item {
	size int = read(Box{value: 4})
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
}
