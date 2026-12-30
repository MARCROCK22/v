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

fn main() {
	$for field in Point.fields {
		_, b, c := triple(field.name)
		$for inner in b.fields {
			println('b ${inner.name}')
		}
		$for inner in c.fields {
			println('c ${inner.name}')
		}
		$for inner in c.limits.fields {
			println('c.limits ${inner.name}')
		}
	}
}
