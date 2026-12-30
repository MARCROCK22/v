struct Circle {
	radius int
}

struct Square {
	side int
}

type Round = Circle
type Shape = Round | Square

fn f[T](_ T, shape Shape) {
	if shape is Round {
		$for field in shape.fields {
			println(field.name)
		}
	}
	println('end')
}

fn main() {
	f(1, Shape(Round(Circle{ radius: 4 })))
}
