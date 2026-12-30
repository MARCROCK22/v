import units

type MyDegree = string

fn main() {
	println(units.kind(MyDegree('a')))
}
