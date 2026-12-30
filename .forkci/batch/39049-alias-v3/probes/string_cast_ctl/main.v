import units

type MyDegree = string

fn main() {
	println(units.is_ab(MyDegree('ab')))
	println(units.is_ab(MyDegree('a')))
}
