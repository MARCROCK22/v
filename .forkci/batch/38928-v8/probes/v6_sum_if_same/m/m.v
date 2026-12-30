module m

pub const size = 3

pub fn twice(n int) int {
	return n * 2
}

pub fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Point {
pub:
	x int = size
}

pub fn (a Point) + (b Point) Point {
	return Point{
		x: a.x + b.x
	}
}

pub const table = {
	'a': 1
	'b': 2
}

pub type Shape = Point | int

pub fn table_of() map[string]int {
	return {
		'c': 3
	}
}

pub struct Box {
pub:
	k int
	v Shape = if size > 5 { Point{} } else { Point{
		x: 8
	} }
}

pub struct Square {}

pub type Shape2 = Box | Square

pub struct Item {
pub mut:
	n     int
	shape Shape2 = Shape2{}
	bare  Shape2
}
