import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	v := MyValue(Item{1})
	w := MyValue(Item{2})
	println(units.eqr(&v, &v))
	println(units.eqr(&v, &w))
}
