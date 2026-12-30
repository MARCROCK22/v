import units

type Degree = string

fn main() {
	println(units.pair_equal(Degree('a'), Degree('a')))
	println(units.pair_equal(Degree('a'), Degree('b')))
	println(units.Pair[Degree]{Degree('a'), Degree('a')}.equal())
}
