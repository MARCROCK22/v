import units

struct Thing {
	n int
	m int
}

type MyValue = Thing | string

fn main() {
	println(units.same(MyValue(Thing{1, 2}), MyValue(Thing{1, 2})))
	println(units.same(MyValue(Thing{1, 2}), MyValue(Thing{1, 3})))
	println(units.same(MyValue(Thing{1, 2}), MyValue('a')))
}
