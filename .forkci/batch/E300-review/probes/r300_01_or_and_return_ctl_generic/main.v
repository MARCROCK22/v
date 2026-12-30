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
		return
	}
	println(shape.radius)
	println('end')
}

fn main() {
	f(1, Circle{ radius: 4 })
}
