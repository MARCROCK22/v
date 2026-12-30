import lib

struct Dot {
	x int
}

fn (a Dot) + (b Dot) Dot {
	return Dot{a.x + b.x}
}

fn (a Dot) - (b Dot) Dot {
	return Dot{a.x - b.x}
}

fn (p Dot) next() Dot {
	return Dot{p.x + 10}
}

fn main() {
	println(lib.f(Dot{1}, Dot{2}).x)
}
