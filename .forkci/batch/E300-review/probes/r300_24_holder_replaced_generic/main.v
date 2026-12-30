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

struct Holder {
	shape Shape
}

fn f[T](_ T, start Holder) {
	mut holder := start
	if holder.shape is Circle {
		holder = Holder{
			shape: Square{}
		}
		$for field in holder.shape.fields {
			println(field.name)
		}
	}
	println(holder.shape is Square)
	println('end')
}

fn main() {
	f(1, Holder{ shape: Circle{} })
}
