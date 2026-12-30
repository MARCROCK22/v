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

pub struct Inner {
pub:
	a int = size
	b int = twice(size)
}

pub struct Mid {
pub:
	i Inner
}

pub struct Box {
pub:
	cb fn () int = fn () int {
		return size
	}
	m Mid
}

pub struct Outer {
pub:
	n int
	b Box
}
