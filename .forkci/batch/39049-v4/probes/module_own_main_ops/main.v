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
	println(Degree(2) == Degree(1))
	println(units.run())
}
