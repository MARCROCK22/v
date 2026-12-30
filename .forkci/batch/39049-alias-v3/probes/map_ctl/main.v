import units

type MyDegree = map[string]int

fn main() {
	println(units.same(MyDegree({ 'a': 1 }), MyDegree({ 'a': 1 })))
	println(units.same(MyDegree({ 'a': 1 }), MyDegree({ 'a': 2 })))
	println(units.differ(MyDegree({ 'a': 1 }), MyDegree({ 'a': 2 })))
}
