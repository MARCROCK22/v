import units

type Value = int | string

type MyDegree = Value

fn main() {
	println(units.same(MyDegree(Value('a')), MyDegree(Value('a'))))
	println(units.same(MyDegree(Value('a')), MyDegree(Value(1))))
}
