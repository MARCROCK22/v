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

pub struct Box {
pub:
	k int
	v int = size
	p Point
	f [2]int = [size, twice(size)]!
}

pub fn (b Box) s() string {
	return "${b.k} ${b.v} ${b.p.x} ${b.f}"
}

@[params]
pub struct Cfg {
pub:
	k int
	v int = size
}

pub fn draw(c Cfg) string {
	return "${c.k} ${c.v}"
}
