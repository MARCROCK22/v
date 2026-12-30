import lib

struct Point {
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x}
}

fn (p Point) next() Point {
	return Point{p.x + 10}
}

fn (p Point) pair() []Point {
	return [p, p.next()]
}

fn (p Point) maybe() ?Point {
	return if p.x > 0 { p.next() } else { none }
}

fn main() {
	println(lib.f(Point{1}, Point{2}).x)
}
