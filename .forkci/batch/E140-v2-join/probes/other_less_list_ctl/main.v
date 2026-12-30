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

fn (a MyPoint) < (b MyPoint) bool {
	return a.x < b.x
}

fn main() {
	println(lib.f([MyPoint{4}, MyPoint{1}]).x)
}
