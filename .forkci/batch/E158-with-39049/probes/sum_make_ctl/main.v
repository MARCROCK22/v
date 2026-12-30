import units

type MyDegree = string

type Any = MyDegree | int

fn main() {
	println(units.make[Any, MyDegree](MyDegree('a')) is MyDegree)
}
