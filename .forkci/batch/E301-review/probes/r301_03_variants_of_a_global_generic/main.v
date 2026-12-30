@[has_globals]
module main

struct Circle {
	radius int
}

struct Square {
	side int
}

type Shape = Circle | Square

__global app_shape = Shape(Circle{})

fn f[T](_ T) {
	$for variant in app_shape.variants {
		println(typeof(variant.typ).name)
		if app_shape is variant {
			println('this')
		}
	}
	println('end')
}

fn main() {
	f(1)
}
