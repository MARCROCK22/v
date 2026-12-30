import units

struct Point {
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn main() {
	mut a := Point{1}
	units.add_to(mut a, Point{2})
	println(a.x)
	println(units.add_first([Point{1}], Point{2}).x)
	println(units.sum(Point{1}, Point{2}).x)
	mut b := units.Point{1}
	units.add_to(mut b, units.Point{2})
	println(b.x)
}
