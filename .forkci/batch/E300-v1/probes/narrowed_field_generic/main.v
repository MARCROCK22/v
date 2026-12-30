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

fn show[T](_ T, holder Holder) {
	if holder.shape is Circle {
		$for field in holder.shape.fields {
			println(field.name)
		}
		$for field in holder.shape.inner.fields {
			println(field.name)
		}
	}
	println('end')
}

fn main() {
	show(1, Holder{ shape: Circle{ radius: 4 } })
}
