struct Box[T] {
	value T
}

fn (b Box[T]) text() string {
	return 'box ${b.value}'
}

fn same[T](value T) T {
	return value
}

const four = Box{value: 4}.value

struct Item {
	size int = four
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
}
