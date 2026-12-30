import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	mut v := Value(Item{1})
	println(units.eqm(mut v, Value(Item{1})))
	println(units.eqm(mut v, Value(Item{2})))
}
