import lib

struct MyPoint {
	x int
}

type Shape = MyPoint | int

fn (p MyPoint) shape() Shape {
	return Shape(p)
}

fn (s Shape) describe() string {
	return match s {
		MyPoint { 'point ${s.x}' }
		int { 'int' }
	}
}

fn main() {
	println(lib.f(MyPoint{1}))
}
