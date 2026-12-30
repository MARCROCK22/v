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
	name string = Box{value: 'x'}.value
}

fn main() {
	println(same(1))
	println(int(Box{value: Id(5)}.value))
}
