import lib

struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

struct App {
	p Point
}

fn main() {
	// USED: _ = Point{1, 1} == Point{2, 1}
	println(lib.same(lib.Point{1, 2}, lib.Point{1, 3}))
	println(lib.own(lib.Has{lib.Point{1, 2}}, lib.Has{lib.Point{1, 3}}))
	println(lib.same(Point{1, 2}, Point{1, 3}))
	println(lib.fields(App{Point{1, 2}}, App{Point{1, 3}}))
}
