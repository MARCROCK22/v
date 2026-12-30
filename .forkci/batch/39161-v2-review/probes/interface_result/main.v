import lib

interface Shape {
	area() int
}

struct Box {
	n int
}

fn (b Box) area() int {
	return b.n
}

struct Point {
	x int
}

fn (p Point) shape() Shape {
	return Box{p.x + 1}
}

fn main() {
	println(lib.f(Point{1}))
}
