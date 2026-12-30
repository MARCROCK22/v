struct Base[T] {
	id T
}

struct Box[T] {
	Base[T]
	value T
}

struct Item {
	size int = Box{value: 4}.id
}

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
}
