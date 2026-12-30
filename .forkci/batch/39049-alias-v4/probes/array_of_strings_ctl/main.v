import units

type MyDegree = []string

fn main() {
	println(units.same(MyDegree(['a']), MyDegree(['a'])))
	println(units.same(MyDegree(['a']), MyDegree(['b'])))
	println(units.differ(MyDegree(['a']), MyDegree(['b'])))
}
