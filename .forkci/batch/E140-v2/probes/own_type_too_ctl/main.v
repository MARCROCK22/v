import lib

struct MyPoint {
pub:
	x int
}

fn (a MyPoint) + (b MyPoint) MyPoint {
	return MyPoint{a.x + b.x}
}

fn (a MyPoint) - (b MyPoint) MyPoint {
	return MyPoint{a.x - b.x}
}

fn main() {
	println(lib.f(MyPoint{1}, MyPoint{2}).x)
	println(lib.f(lib.Point{1}, lib.Point{2}).x)
}
