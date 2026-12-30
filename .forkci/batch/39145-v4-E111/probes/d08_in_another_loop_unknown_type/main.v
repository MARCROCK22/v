struct Point {
	x int
}

const point = Point{}

fn show[T](x T) {
	$for other in Point.fields {
	println(other.name)
	$for item in Settings.fields {
		println(item.name)
	}
	}
	println(x)
}

fn main() {
	show(1)
}
