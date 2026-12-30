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

struct Config {
	a int
	b int
}

fn f[T](_ T, shape Shape) {
	$for outer in Config.fields {
		if shape is Circle {
			$for field in shape.fields {
				println('${outer.name}.${field.name}')
			}
		}
	}
	println('end')
}

fn main() {
	f(1, Circle{ radius: 4 })
}
