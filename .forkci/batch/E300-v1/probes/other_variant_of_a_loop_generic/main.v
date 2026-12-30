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

fn show[T](_ T, shape Shape) {
	$for variant in shape.variants {
		if shape is variant {
			println(typeof(variant.typ).name)
			$for field in shape.fields {
				println(field.name)
			}
		}
	}
	println('end')
}

fn main() {
	show(1, Circle{ radius: 4 })
}
