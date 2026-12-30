import units

type Name = string

type Degree = Name

fn main() {
	println(units.same(Degree(Name('a')), Degree(Name('a'))))
	println(units.same(Degree(Name('a')), Degree(Name('b'))))
	println(units.differ(Degree(Name('a')), Degree(Name('b'))))
}
