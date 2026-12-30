module units

pub struct Point {
pub:
	x int
}

pub fn (a Point) + (b Point) Point {
	return Point{a.x + b.x + 100}
}

pub fn add_to[T](mut a T, b T) {
	a += b
}

pub fn add_first[T](list []T, x T) T {
	mut l := list.clone()
	l[0] += x
	return l[0]
}

pub fn sum[T](a T, b T) T {
	mut s := a
	s += b
	return s
}
