@[has_globals]
module main

struct Inner {
	low int
}

struct Circle {
	radius int
	inner  Inner
}

fn (c Circle) name() string {
	return 'circle'
}

struct Square {
	side int
}

enum Color {
	red
	green
}

type Shape = Circle | Color | Square

interface Figure {
	inner Inner
}

__global app_shape = Shape(Circle{})

fn f[T](_ T) {
	if app_shape is Circle {
		$for field in app_shape.fields {
			println(field.name)
		}
	}
	println('end')
}

fn main() {
	f(1)
}
