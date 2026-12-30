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
	println(lib.Pair[MyPoint]{MyPoint{1}, MyPoint{2}}.gap().x)
}
