import units

type MyDegree = string

fn main() {
	println(units.pair_equal(MyDegree('a'), MyDegree('a')))
	println(units.pair_equal(MyDegree('a'), MyDegree('b')))
	println(units.Pair[MyDegree]{MyDegree('a'), MyDegree('a')}.equal())
}
