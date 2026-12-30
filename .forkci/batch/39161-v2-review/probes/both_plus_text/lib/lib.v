module lib

pub struct Point {
pub:
	name string
}

fn (a Point) + (b Point) Point {
	return Point{a.name + b.name}
}

pub fn f[T](a T, b T) string {
	return '${a + b}'
}
