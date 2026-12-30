import units

type MyDegree = string

fn main() {
	l := units.sorted([MyDegree('b'), MyDegree('c'), MyDegree('a')])
	println(l.map(string(it)))
}
