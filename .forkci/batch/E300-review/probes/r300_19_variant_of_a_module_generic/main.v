import shapes { Disk }

struct Circle {
	radius int
}

fn f[T](_ T, shape shapes.Shape) {
	if shape is shapes.Circle {
		$for field in shape.fields {
			println(field.name)
		}
	} else if shape is Disk {
		$for field in shape.fields {
			println(field.name)
		}
	}
	println('end')
}

fn main() {
	println(Circle{ radius: 4 }.radius)
	f(1, shapes.Circle{ size: 2 })
	f(1, Disk{ width: 2 })
}
