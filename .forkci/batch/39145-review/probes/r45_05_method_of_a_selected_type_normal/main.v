import config { Point }

fn show(x int) {
	$for attr in Point.add.attributes {
		println(attr.name)
	}
	println(x)
}

fn main() {
	show(1)
	println(Point{}.add(3))
}
