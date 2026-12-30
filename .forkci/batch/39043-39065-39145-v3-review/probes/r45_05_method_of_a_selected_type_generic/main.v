import config { Point }

fn show[T](x T) {
	$for attr in Point.add.attributes {
		println(attr.name)
	}
	println(x)
}

fn main() {
	show(1)
	println(Point{}.add(3))
}
