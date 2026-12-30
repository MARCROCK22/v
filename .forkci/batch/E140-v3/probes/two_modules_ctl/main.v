import mid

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
	println(mid.f(MyPoint{1}, MyPoint{2}).x)
	println(mid.name())
}
