import units

struct Dot {
	x int
}

fn (a Dot) + (b Dot) Dot {
	return Dot{a.x + b.x}
}

fn main() {
	mut a := Dot{1}
	units.add_to(mut a, Dot{2})
	println(a.x)
	println(units.add_first([Dot{1}], Dot{2}).x)
	println(units.sum(Dot{1}, Dot{2}).x)
	mut b := units.Point{1}
	units.add_to(mut b, units.Point{2})
	println(b.x)
}
