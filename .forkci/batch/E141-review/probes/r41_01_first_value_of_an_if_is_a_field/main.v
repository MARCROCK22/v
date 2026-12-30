struct Point {
	x int
	y int
}

fn main() {
	point := Point{
		x: 4
		y: 6
	}
	$for field in Point.fields {
		a, b := if field.name == 'x' {
			point.$(field.name), field.name
		} else {
			0, 'none'
		}
		println(a + 1)
		println(b.len)
	}
}
