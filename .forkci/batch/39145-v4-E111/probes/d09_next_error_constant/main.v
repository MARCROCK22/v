struct Point {
	x int
}

const point = Point{}

fn show[T](x T) {
	$for item in point.fields {
		println(item.name)
	}
	println(missing)
	println(x)
}

fn main() {
	show(1)
}
