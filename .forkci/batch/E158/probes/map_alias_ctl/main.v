import units

type MyDegree = map[string]int

fn main() {
	println(units.get(MyDegree({ 'x': 1, 'y': 2 })))
}
