struct Point {
	x int
	y int
}

struct Settings {
	limits Point
	name   string
}

fn pair(name string) (int, Point) {
	return name.len, Point{ y: name.len }
}

fn points(name string) (Point, Point) {
	return Point{ x: name.len }, Point{ y: name.len }
}

fn triple(name string) (int, Point, Settings) {
	return name.len, Point{}, Settings{}
}

fn find(name string) ?(int, Point) {
	if name == 'x' {
		return none
	}
	return name.len, Point{}
}

fn (p Point) sum() int {
	return p.x + p.y
}

fn main() {
	$for method in Point.methods {
		_, b := pair(method.name)
		$for inner in b.fields {
			println('${method.name} ${inner.name}')
		}
	}
	println(Point{}.sum())
}
