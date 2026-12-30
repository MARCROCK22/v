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


pub fn get(n int) !int {
	return if n > 0 { n } else { error("bad") }
}

pub struct Box {
pub:
	v int = get(0) or { err.msg().len + size }
}
