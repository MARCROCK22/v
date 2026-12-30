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
	match shape {
		Circle, Square {
			$for field in shape.fields {
				println(field.name)
			}
		}
		else {}
	}
	println('end')
}

fn main() {
	f(1, Circle{ radius: 4 })
	f(1, Square{ side: 2 })
}
