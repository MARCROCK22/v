import units

enum Color {
	red
	blue
}

type MyDegree = Color

fn main() {
	println(units.same(MyDegree(Color.red), MyDegree(Color.red)))
	println(units.same(MyDegree(Color.red), MyDegree(Color.blue)))
	println(units.differ(MyDegree(Color.red), MyDegree(Color.blue)))
}
