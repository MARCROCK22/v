import units

type MyDegree = string

type Any = MyDegree | int

fn main() {
	v := Any(units.pass(MyDegree('a')))
	println(v is MyDegree)
	println(v is int)
}
