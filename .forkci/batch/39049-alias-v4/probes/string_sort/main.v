import units

type Degree = string

fn main() {
	l := units.sorted([Degree('b'), Degree('c'), Degree('a')])
	println(l.map(string(it)))
}
