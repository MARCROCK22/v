import units

type Degree = []string

fn main() {
	println(units.same(Degree(['a']), Degree(['a'])))
	println(units.same(Degree(['a']), Degree(['b'])))
	println(units.differ(Degree(['a']), Degree(['b'])))
}
