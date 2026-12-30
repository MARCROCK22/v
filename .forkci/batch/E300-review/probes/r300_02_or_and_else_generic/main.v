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

fn f[T](n T, shape Shape) {
	if shape !is Circle || n < 0 {
		println(1)
	} else {
		$for field in shape.fields {
			println(field.name)
		}
	}
	println('end')
}

fn main() {
	f(1, Circle{ radius: 4 })
}
