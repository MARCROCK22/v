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

fn (p MyPoint) next() MyPoint {
	return MyPoint{p.x + 10}
}

fn (p MyPoint) pair() []MyPoint {
	return [p, p.next()]
}

fn (p MyPoint) maybe() ?MyPoint {
	return if p.x > 0 { p.next() } else { none }
}

fn main() {
	println(lib.f(MyPoint{1}, MyPoint{2}).x)
}
