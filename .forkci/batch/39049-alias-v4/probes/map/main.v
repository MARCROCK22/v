import units

type Degree = map[string]int

fn main() {
	println(units.same(Degree({ 'a': 1 }), Degree({ 'a': 1 })))
	println(units.same(Degree({ 'a': 1 }), Degree({ 'a': 2 })))
	println(units.differ(Degree({ 'a': 1 }), Degree({ 'a': 2 })))
}
