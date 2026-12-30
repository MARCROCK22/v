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
		mut a, b := if field.name == 'x' {
			1, point.$(field.name)
		} else {
			2, 0
		}
		a += 1
		println(a)
		println(b)
	}
}
