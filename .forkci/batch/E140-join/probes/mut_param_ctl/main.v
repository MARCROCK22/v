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
	mut p := MyPoint{1}
	q := lib.f(mut p, MyPoint{2})
	println('${q.x} ${p.x}')
}
