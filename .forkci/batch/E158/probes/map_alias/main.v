import units

type Degree = map[string]int

fn main() {
	println(units.get(Degree({ 'x': 1, 'y': 2 })))
}
