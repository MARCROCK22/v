import lib

type MyPoint = f64 | int

fn (p MyPoint) next() MyPoint {
	return if p is int { MyPoint(p + 1) } else { MyPoint(0) }
}

fn main() {
	println(lib.f(MyPoint(1)))
}
