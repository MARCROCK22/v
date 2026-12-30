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

fn main() {
	p := lib.Pair[Dot]{
		a: Dot{1}
		b: Dot{2}
	}
	println(p.diff().x)
}
