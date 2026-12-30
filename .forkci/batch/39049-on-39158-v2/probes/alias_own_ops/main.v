import units

type Degree = f64

fn (a Degree) == (b Degree) bool {
	return f64(a) == f64(b) + 1
}

fn (a Degree) + (b Degree) Degree {
	return Degree(f64(a) + f64(b) + 7)
}

fn (a Degree) < (b Degree) bool {
	return f64(a) < f64(b)
}

fn main() {
	println(units.same(Degree(2.5), Degree(1.5)))
	println(units.same(Degree(1.25), Degree(1.75)))
	println(f64(units.add(Degree(1), Degree(2))))
	println(f64(units.total([Degree(1), Degree(2)])))
	println(units.less(Degree(1), Degree(2)))
}
