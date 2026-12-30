import lib

struct Point {
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn (p Point) maybe() ?Point {
	if p.x > 0 {
		return Point{p.x + 10}
	}
	return none
}

fn main() {
	println(lib.f(Point{1}, Point{2}))
	println(lib.f(Point{0}, Point{2}))
}
