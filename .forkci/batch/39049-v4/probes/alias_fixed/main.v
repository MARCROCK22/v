import units

type Degree = f64

fn main() {
	println(units.same([Degree(1.25)]!, [Degree(1.25)]!))
	println(units.same([Degree(1.25)]!, [Degree(1.75)]!))
}
