import units

enum MyDegree {
	low
	high
}

fn main() {
	println(units.same(MyDegree.low, MyDegree.low))
	println(units.same(MyDegree.low, MyDegree.high))
}
