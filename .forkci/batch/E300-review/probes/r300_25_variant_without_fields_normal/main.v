struct Empty {}

struct Square {
	side int
}

type Shape = Empty | Square

fn f(_ int, shape Shape) {
	if shape is Empty {
		$for field in shape.fields {
			println(field.name)
		}
	}
	println('end')
}

fn main() {
	f(1, Empty{})
}
