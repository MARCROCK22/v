struct Point {
	x int
}

@[inline]
@[description: 'static']
fn Point.at(first int) Point {
	return Point{
		x: first
	}
}

fn Point.plain() Point {
	return Point{}
}

@[description: 'method']
fn (p Point) add(second int) int {
	return p.x + second
}

fn show[T](x T) {
	$for item in Point.add.attributes {
		println('${item.name}=${item.arg}')
	}
	println(x)
}

fn main() {
	show(1)
	println(Point.at(3).add(4) + Point.plain().x)
}
