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
	size int = if same(2) == 2 { Box{value: 4}.value } else { 0 }
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
}
