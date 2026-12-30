import lib

enum MyPoint {
	red
	blue
}

fn (p MyPoint) next() MyPoint {
	return if p == .red { .blue } else { .red }
}

fn main() {
	println(lib.f(MyPoint.red))
}
