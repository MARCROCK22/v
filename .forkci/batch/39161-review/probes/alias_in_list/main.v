import lib

struct Dot {
	x int
}

type Label = Dot

fn (a Dot) - (b Dot) Dot {
	return Dot{a.x - b.x}
}

fn (a Dot) * (b Dot) []Label {
	return [Label(a), Label(b)]
}

fn main() {
	println(lib.f(Dot{1}, Dot{4}))
}
