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

pub fn (p MyPoint) show() string {
	return 'main ${p.x}'
}

fn main() {
	println(lib.f(MyPoint{1}, MyPoint{2}))
}
