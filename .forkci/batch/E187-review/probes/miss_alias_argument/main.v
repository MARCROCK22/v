struct Box[T] {
	value T
}

fn (b Box[T]) text() string {
	return 'box ${b.value}'
}

fn same[T](value T) T {
	return value
}

type Id = int

struct Item {
	id Id = Box{value: Id(4)}.value
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(int(items['a'].id))
}
