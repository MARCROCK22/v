module lib

pub struct Point {
pub:
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x * 100 + b.x}
}

pub fn f[T](a T, b T) T {
	c := a + b
	return c - a
}
