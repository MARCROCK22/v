module lib

pub struct Point {
pub:
	name string
}

fn (p Point) next() int {
	return p.name.len
}

pub fn f[T](a T, b T) bool {
	return a.next() == b
}
