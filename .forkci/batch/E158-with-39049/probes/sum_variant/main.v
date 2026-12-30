import units

type Degree = string

type Any = Degree | int

fn main() {
	v := Any(units.pass(Degree('a')))
	println(v is Degree)
	println(v is int)
}
