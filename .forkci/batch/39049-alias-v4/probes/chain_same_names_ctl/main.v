import units

type Name = string

type MyDegree = Name

fn main() {
	println(units.same(MyDegree(Name('a')), MyDegree(Name('a'))))
	println(units.same(MyDegree(Name('a')), MyDegree(Name('b'))))
	println(units.differ(MyDegree(Name('a')), MyDegree(Name('b'))))
}
