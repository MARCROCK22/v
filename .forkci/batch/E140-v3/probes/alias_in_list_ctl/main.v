import lib

struct Dot {
	x int
}

type Tag = Dot

fn (a Dot) - (b Dot) Dot {
	return Dot{a.x - b.x}
}

fn (a Dot) * (b Dot) []Tag {
	return [Tag(a), Tag(b)]
}

fn main() {
	println(lib.f(Dot{1}, Dot{4}))
}
