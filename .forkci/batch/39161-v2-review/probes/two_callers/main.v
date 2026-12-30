import lib
import paint

enum Color {
	red
	green
}

struct Point {
	x int
}

fn (p Point) color() Color {
	return if p.x > 1 { .green } else { .red }
}

fn main() {
	println(lib.f(Point{1}, 5))
	println(lib.f(Point{2}, Color.red))
	println(paint.first())
}
