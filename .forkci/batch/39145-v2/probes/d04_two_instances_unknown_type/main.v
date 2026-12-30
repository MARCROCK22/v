struct Point {
	x int
}

const point = Point{}

fn show[T](x T) {
	$for item in Settings.fields {
		println(item.name)
	}
	println(x)
}

fn main() {
	show(1)
	show('a')
	show(1.5)
}
