import units

type Value = map[string]int | string

fn main() {
	println(units.same(Value({ 'k': 1 }), Value({ 'k': 1 })))
	println(units.same(Value({ 'k': 1 }), Value({ 'k': 2 })))
}
