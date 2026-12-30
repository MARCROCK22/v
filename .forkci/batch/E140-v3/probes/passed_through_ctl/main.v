import mid

struct Dot {
	x int
}

fn (a Dot) + (b Dot) Dot {
	return Dot{a.x + b.x}
}

fn (a Dot) - (b Dot) Dot {
	return Dot{a.x - b.x}
}

fn main() {
	println(mid.g(Dot{1}, Dot{2}).x)
}
