interface Shape {
	area() int
}

struct Box[T] {
	value T
}

fn (b Box[T]) area() int {
	return int(sizeof(T))
}

struct Item {
	size  int   = Box{value: 4}.value
	shape Shape = Box{value: u8(1)}
}

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
	println(items['a'].shape.area())
}
