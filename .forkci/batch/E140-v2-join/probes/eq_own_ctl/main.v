import lib

struct MyPoint {
	x int
}

fn (a MyPoint) + (b MyPoint) MyPoint {
	return MyPoint{a.x + b.x}
}

fn (a MyPoint) - (b MyPoint) MyPoint {
	return MyPoint{a.x - b.x}
}

fn (a MyPoint) == (b MyPoint) bool {
	return a.x % 10 == b.x % 10
}

fn main() {
	println(lib.f(MyPoint{10}, MyPoint{2}))
}
