import units

type Point = f64

fn main() {
	println(units.same(Point(1.25), Point(1.25)))
	println(units.same(Point(1.25), Point(1.75)))
}
