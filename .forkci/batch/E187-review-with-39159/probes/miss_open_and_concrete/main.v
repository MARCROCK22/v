struct Box[T] {
	value T
}

fn (b Box[T]) text() string {
	return 'box ${b.value}'
}

fn same[T](value T) T {
	return value
}

struct Outer[T] {
	box  Box[T] = Box[T]{}
	size int = Box{value: 4}.value
}

fn main() {
	println(same(1))
	list := map[string]Outer[string]{}
	println(list['a'].size)
	println(list['a'].box.value.len)
}
