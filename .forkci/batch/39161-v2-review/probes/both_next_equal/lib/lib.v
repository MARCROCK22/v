module lib

pub struct Point {
pub:
	name string
}

fn (p Point) next() Point {
	return Point{p.name + '!'}
}

pub fn f[T](a T, b T) bool {
	return a.next() == b
}
