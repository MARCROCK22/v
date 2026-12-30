import lib

struct MyPoint {
	x int
}

enum Color {
	red
	blue
}

fn (p MyPoint) color() Color {
	return if p.x == 1 { .blue } else { .red }
}

fn main() {
	println(lib.f(MyPoint{1}))
}
