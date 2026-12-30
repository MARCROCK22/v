import units

enum Color {
	red
	blue
}

type Degree = Color

fn main() {
	println(units.same(Degree(Color.red), Degree(Color.red)))
	println(units.same(Degree(Color.red), Degree(Color.blue)))
	println(units.differ(Degree(Color.red), Degree(Color.blue)))
}
