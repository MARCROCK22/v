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

fn show(square ?Square) {
	if square == none {
		return
	}
	$for field in square.fields {
		println(field.name)
	}
	println('end')
}

fn main() {
	show(Square{ side: 2 })
}
