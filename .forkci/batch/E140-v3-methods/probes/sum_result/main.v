import lib

struct Point {
	x int
}

type Shape = Point | int

fn (p Point) shape() Shape {
	return Shape(p)
}

fn (s Shape) describe() string {
	return match s {
		Point { 'point ${s.x}' }
		int { 'int' }
	}
}

fn main() {
	println(lib.f(Point{1}))
}
