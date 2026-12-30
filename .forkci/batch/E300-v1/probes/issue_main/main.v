struct Circle {
	radius int
}

struct Square {
	side int
}

type Shape = Circle | Square

fn main() {
	shape := Shape(Circle{})
	if shape is Circle {
		$for field in shape.fields {
			println(field.name)
		}
	}
}
