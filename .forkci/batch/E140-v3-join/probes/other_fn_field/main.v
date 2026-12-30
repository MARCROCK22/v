import lib

struct Point {
	x    int
	make fn () Point @[required]
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x, a.make}
}

fn seven() Point {
	return Point{7, seven}
}

fn main() {
	println(lib.f(Point{1, seven}, Point{2, seven}).x)
}
