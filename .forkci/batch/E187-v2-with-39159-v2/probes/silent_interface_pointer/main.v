struct Box[T] {
	value T
}

fn (b Box[T]) text() string {
	return 'box ${b.value}'
}

fn same[T](value T) T {
	return value
}

interface Text {
	text() string
}

struct Item {
	shape Text = &Box{value: 4}
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].shape.text())
}
