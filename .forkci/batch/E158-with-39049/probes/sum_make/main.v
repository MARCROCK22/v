import units

type Degree = string

type Any = Degree | int

fn main() {
	println(units.make[Any, Degree](Degree('a')) is Degree)
}
