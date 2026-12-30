struct Point {
	x int
}

const point = Point{}

fn show[T int | string](x T) {
	$for item in point.fields {
		println(item.name)
	}
	println(x)
}

fn main() {
	show(1)
}
