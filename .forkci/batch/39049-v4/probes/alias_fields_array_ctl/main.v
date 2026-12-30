import units

type MyDegree = f64

struct Reading {
	at    int
	value MyDegree
}

fn main() {
	println(units.same([Reading{1, 1.25}], [Reading{1, 1.25}]))
	println(units.same([Reading{1, 1.25}], [Reading{1, 1.75}]))
}
