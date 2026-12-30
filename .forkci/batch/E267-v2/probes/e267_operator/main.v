struct Unit {
	n int
}

fn (u Unit) label() string {
	return 'unit ${u.n}'
}

fn (a Unit) + (b Unit) Unit {
	return Unit{a.n + b.n}
}

const one = Unit{1}

struct Item {
	sum Unit = one + one
}

fn main() {
	items := map[string]Item{}
	println(items['a'].sum.n)
}
