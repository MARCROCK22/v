import lib

struct Point {
pub:
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x}
}

pub fn (p Point) show() string {
	return 'main ${p.x}'
}

fn main() {
	println(lib.f(Point{1}, Point{2}))
}
