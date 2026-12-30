module lib

pub struct Point {
pub:
	x int
	y int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x, a.y}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x, a.y}
}

fn (a Point) < (b Point) bool {
	return a.x < b.x
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

pub fn all[T](a T, b T) T {
	mut c := a + b
	c += b
	return if a < b { c } else { c - b }
}

pub fn sorted[T](xs []T) []T {
	mut ys := xs.clone()
	ys.sort(a < b)
	return ys
}
