import lib

struct Point {
	x int
}

enum Color {
	red
	blue
}

fn (p Point) color() Color {
	return if p.x == 1 { .blue } else { .red }
}

fn main() {
	println(lib.f(Point{1}))
}
