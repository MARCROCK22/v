import config

struct Point {
	y int
}

@[noinline]
fn Point.at() int {
	return Point{}.y
}

fn main() {
	config.show(1)
	println(Point.at())
	$for item in Point.at.attributes {
		println(item.name)
	}
	println(config.Point.at(3).add(4) + config.Point.plain().x)
}
