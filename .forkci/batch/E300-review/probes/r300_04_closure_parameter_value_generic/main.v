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

fn f[T](_ T, shape Shape) {
	if shape is Circle {
		println(shape.radius)
		show := fn (shape Square) {
			$for field in shape.fields {
				println('${field.name}=${shape.$(field.name)}')
			}
		}
		show(Square{
			side: 2
		})
	}
	println('end')
}

fn main() {
	f(1, Circle{ radius: 4 })
}
