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
		mut a, b := match field.name {
			'x' { 'one', point.$(field.name) }
			else { 'other', 0 }
		}
		a += '!'
		println(a.len)
		println(b)
	}
}
