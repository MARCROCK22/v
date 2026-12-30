type Number = f64 | int

struct Point {
	x int
}

const point = Point{}

fn show[T Number](value T) {
	$for field in point.fields {
		println(field.name)
	}
	println(value)
}

fn main() {
	show(1)
	println(point)
}
