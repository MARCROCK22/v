struct Point {
	x int
}

const point = Point{}

fn show[T](x T) {
	$for item in point.fields {
		println(item.name)
		println(x)
	}
	println(x)
}

fn main() {
	show(1)
}
