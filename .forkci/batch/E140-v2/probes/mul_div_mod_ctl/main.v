import lib

struct MyPoint {
	x int
}

fn (a MyPoint) * (b MyPoint) MyPoint {
	return MyPoint{a.x * b.x}
}

fn (a MyPoint) / (b MyPoint) MyPoint {
	return MyPoint{a.x / b.x}
}

fn (a MyPoint) % (b MyPoint) MyPoint {
	return MyPoint{a.x % b.x}
}


fn main() {
	println(lib.f(MyPoint{7}, MyPoint{3}).x)
}
