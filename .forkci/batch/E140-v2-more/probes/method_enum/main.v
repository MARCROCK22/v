import lib

enum Point {
	red
	blue
}

fn (p Point) next() Point {
	return if p == .red { .blue } else { .red }
}

fn main() {
	println(lib.f(Point.red))
}
