import lib
import other

struct Dot {
	x int
}

fn (a Dot) + (b Dot) Dot {
	return Dot{a.x * b.x}
}

fn (a Dot) - (b Dot) Dot {
	return Dot{a.x - b.x}
}

fn main() {
	println(lib.f(other.Point{1}, other.Point{2}).x)
	println(lib.f(Dot{3}, Dot{4}).x)
}
