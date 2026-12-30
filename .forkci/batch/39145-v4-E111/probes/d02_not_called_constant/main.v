struct Point {
	x int
}

const point = Point{}

fn show[T](x T) {
	$for item in point.fields {
		println(item.name)
	}
	println(x)
}

fn main() {
	println('end')
}
