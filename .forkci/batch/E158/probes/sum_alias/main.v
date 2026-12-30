import units

type Value = int | string

type Degree = Value

fn main() {
	println(units.same(Degree(Value('a')), Degree(Value('a'))))
	println(units.same(Degree(Value('a')), Degree(Value(1))))
}
