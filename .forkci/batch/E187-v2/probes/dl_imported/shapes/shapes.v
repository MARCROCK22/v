module shapes

struct Point {
	x int
}

pub struct Box[T] {
pub:
	value T
}

pub struct Item {
pub:
	size int = Box{value: Point{x: 4}}.value.x
}
