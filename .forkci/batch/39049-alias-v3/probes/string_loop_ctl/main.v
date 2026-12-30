import units

type MyDegree = string

fn main() {
	println(units.grow(MyDegree('a'), MyDegree('b'), MyDegree('abbb')))
}
