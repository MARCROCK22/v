import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	mut v := MyValue(Item{1})
	println(units.eqm(mut v, MyValue(Item{1})))
	println(units.eqm(mut v, MyValue(Item{2})))
}
