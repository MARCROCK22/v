struct Point {
	x int
	y int
}

fn show[T](x T) {
	{
		struct Point {
			z int
		}

		$for field in Point.fields {
			println(field.name)
		}
		println(Point{}.z)
	}
	$for field in Point.fields {
		println(field.name)
	}
	println(Point{}.x)
	println(x)
}

fn main() {
	show(1)
}
