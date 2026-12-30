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

fn (p MyPoint) two() (MyPoint, MyPoint) {
	return MyPoint{p.x + 10}, MyPoint{p.x + 1}
}

fn main() {
	println(lib.f(MyPoint{1}, MyPoint{2}).x)
}
