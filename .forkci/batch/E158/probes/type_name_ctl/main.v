import units

type MyDegree = string

fn main() {
	println(units.name(MyDegree('a')).contains('MyDegree'))
}
