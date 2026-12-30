module lib

pub struct Point {
pub:
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x * 100 + b.x}
}

fn (a Point) - (b Point) Point {
	return Point{b.x - a.x}
}

pub fn f[T](a T, b T) string {
	c := a + b
	d := c - a
	x := Point{1} + Point{2}
	y := x - Point{1}
	return '${d == b} ${y.x}'
}
