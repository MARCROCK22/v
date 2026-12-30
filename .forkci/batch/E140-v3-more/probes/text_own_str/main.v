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

fn (p Point) str() string {
	return 'main ${p.x}'
}

fn main() {
	println(lib.f(Point{1}, Point{2}))
}
