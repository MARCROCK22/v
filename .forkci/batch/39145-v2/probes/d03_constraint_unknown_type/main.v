struct Point {
	x int
}

const point = Point{}

fn show[T int | string](x T) {
	$for item in Settings.fields {
		println(item.name)
	}
	println(x)
}

fn main() {
	show(1)
}
