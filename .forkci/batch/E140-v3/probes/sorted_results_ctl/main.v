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

fn (a Dot) < (b Dot) bool {
	return a.x < b.x
}

fn main() {
	println(lib.f(Dot{1}, Dot{2}).map(it.x))
}
