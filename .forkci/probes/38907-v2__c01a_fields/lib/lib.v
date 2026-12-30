module lib

pub struct Point {
pub:
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn differ[T](a T, b T) bool {
	return a != b
}

pub fn fields[T](a T, b T) string {
	mut s := ''
	$for f in T.fields {
		r0 := a.$(f.name) == b.$(f.name)
		r1 := a.$(f.name) != b.$(f.name)
		s += '${r0} ${r1};'
	}
	return s
}

pub fn wrapped[T](a T, b T) bool {
	return [a] == [b]
}

pub struct Has {
pub:
	p Point
}

pub fn own(a Has, b Has) string {
	return fields(a, b)
}
