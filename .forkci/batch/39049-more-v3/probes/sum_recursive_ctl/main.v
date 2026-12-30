import units

type MyValue = []MyValue | string

fn main() {
	println(units.same(MyValue([MyValue('a')]), MyValue([MyValue('a')])))
	println(units.same(MyValue([MyValue('a')]), MyValue([MyValue('b')])))
}
