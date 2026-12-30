struct Point {
	x int
}

const point = Point{}

fn show[T](x T) {
	g := fn () {
	$for item in point.fields {
		println(item.name)
	}
	}
	g()
	println(x)
}

fn main() {
	show(1)
}
