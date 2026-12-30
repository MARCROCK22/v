import lib

struct MyPoint {
	x    int
	make fn () MyPoint @[required]
}

fn (a MyPoint) + (b MyPoint) MyPoint {
	return MyPoint{a.x + b.x, a.make}
}

fn seven() MyPoint {
	return MyPoint{7, seven}
}

fn main() {
	println(lib.f(MyPoint{1, seven}, MyPoint{2, seven}).x)
}
