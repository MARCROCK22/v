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

pub fn f[T](a T, b T) T {
	mut c := a + b
	c += b
	return c - a
}
