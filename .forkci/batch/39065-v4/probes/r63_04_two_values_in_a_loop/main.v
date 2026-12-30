struct Point {
	x int
	y int
}

fn pair(name string) (Point, Point) {
	return Point{ x: name.len }, Point{}
}

fn main() {
	$for field in Point.fields {
		a, b := pair(field.name)
		$for inner in a.fields {
			println(inner.name)
		}
		$for inner in b.fields {
			println(inner.name)
		}
		println(a.x + b.y)
	}
}
