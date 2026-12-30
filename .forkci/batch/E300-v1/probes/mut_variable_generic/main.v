struct Inner {
	low int
}

struct Circle {
mut:
	radius int
	inner  Inner
}

fn (c Circle) area() int {
	return c.radius * 3
}

struct Square {
	side int
}

enum Color {
	red
	green
}

type Shape = Circle | Color | Square

fn (s Shape) kind() string {
	return 'shape'
}

interface Figure {
	inner Inner
}

struct Holder {
	shape Shape
}

fn change[T](_ T, mut shape Shape) {
	if mut shape is Circle {
		$for field in shape.fields {
			$if field.typ is int {
				shape.$(field.name) = 7
			}
		}
		println(shape.radius)
	}
}

fn main() {
	mut own := Shape(Circle{})
	change(1, mut own)
}
