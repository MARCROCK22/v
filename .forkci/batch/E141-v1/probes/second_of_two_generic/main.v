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

fn show[T](x T) {
	$for field in T.fields {
		_, b := pair(field.name)
		$for inner in b.fields {
			println(inner.name)
		}
	}
	println(x.name)
}

fn main() {
	show(Settings{ name: 'n' })
}
