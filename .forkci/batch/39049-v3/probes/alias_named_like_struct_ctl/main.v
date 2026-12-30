import units

type MyPoint = f64

fn main() {
	println(units.same(MyPoint(1.25), MyPoint(1.25)))
	println(units.same(MyPoint(1.25), MyPoint(1.75)))
}
