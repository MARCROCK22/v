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

interface Named {
	name() string
}

fn f[T](_ T, figure Figure) {
	if figure is Named {
		println(figure.name())
		$for field in figure.fields {
			println(field.name)
		}
	}
	println('end')
}

fn main() {
	f(1, Circle{ radius: 4 })
}
