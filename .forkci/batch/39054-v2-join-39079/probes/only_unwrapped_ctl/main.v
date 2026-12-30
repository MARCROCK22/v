type Value = int | string
type Id = int

struct Item {
	n int
}

struct Holder {
	v ?Value
	n ?int
}

fn main() {
	a := ?Value(Value(7))
	if a != none {
		println('${a}')
	}
	println('${a}')
	b := ?int(3)
	if b != none {
		println('${b} ${b:03}')
	}
	println('${b}')
	c := ?Id(4)
	if c != none {
		println('${c}')
	}
	d := ?Item(Item{5})
	if d != none {
		println('${d.n}')
	}
	h := Holder{
		v: Value('x')
		n: 6
	}
	if h.v != none && h.n != none {
		println('${h.v} ${h.n}')
	}
	println('${h.n}')
}
