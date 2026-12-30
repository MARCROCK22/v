struct Point {
	x int
}

@[inline]
fn Point.at(x int) Point {
	return Point{
		x: x
	}
}

fn main() {
	$for attr in Point.at.attributes {
		println(attr.name)
	}
	println(Point.at(3).x)
}
