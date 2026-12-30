import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	v := Value(Item{1})
	w := Value(Item{2})
	println(units.eqr(&v, &v))
	println(units.eqr(&v, &w))
}
