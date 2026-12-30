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
		show := fn () {
			shape := Square{
				side: 2
			}
			$for field in shape.fields {
				println(field.name)
			}
			_ = shape
		}
		show()
	}
	println('end')
}

fn main() {
	f(1, Circle{ radius: 4 })
}
