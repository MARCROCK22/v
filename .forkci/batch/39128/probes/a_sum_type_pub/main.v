import lib

type Shape = bool | f64

pub fn Shape.new() Shape {
	return Shape(1.5)
}

fn main() {
	println(lib.f())
	s := Shape.new()
	println(s is f64)
}
