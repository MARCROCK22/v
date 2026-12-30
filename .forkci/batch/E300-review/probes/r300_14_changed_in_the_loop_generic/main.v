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

fn f[T](_ T, start Shape) {
	mut shape := start
	if mut shape is Circle {
		$for field in shape.fields {
			println('${field.name}=${shape.$(field.name)}')
			shape = Shape(Square{
				side: 9
			})
		}
	}
	println('end')
}

fn main() {
	f(1, Circle{ radius: 4 })
}
