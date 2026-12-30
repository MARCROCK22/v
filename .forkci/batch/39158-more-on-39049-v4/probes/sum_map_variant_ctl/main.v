import units

type MyValue = map[string]int | string

fn main() {
	println(units.same(MyValue({ 'k': 1 }), MyValue({ 'k': 1 })))
	println(units.same(MyValue({ 'k': 1 }), MyValue({ 'k': 2 })))
}
