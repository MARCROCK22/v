struct Point {
	x int
}

const point = Point{}

fn show[T](x T) {
	$for item in Settings.fields {
		println(item.name)
		println(x)
	}
	println(x)
}

fn main() {
	show(1)
}
