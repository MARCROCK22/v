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
	text string = Box{value: 4}.text()
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].text)
}
