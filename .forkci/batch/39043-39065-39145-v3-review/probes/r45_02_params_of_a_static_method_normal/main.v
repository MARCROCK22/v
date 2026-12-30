struct Point {
	x int
}

@[marked]
fn Point.at(first int) Point {
	return Point{
		x: first
	}
}

@[noted]
fn (p Point) add(second int) int {
	return p.x + second
}

fn show(x int) {
	$for param in Point.at.params {
		println(param.name)
	}
	println(x)
}

fn main() {
	show(1)
	println(Point.at(3).add(4))
}
