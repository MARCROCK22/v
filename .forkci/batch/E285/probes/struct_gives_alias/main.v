import lib

struct Pos {
	x int
}

type Way = int

fn (a Pos) - (b Pos) Way {
	return Way(a.x - b.x)
}

fn (a Way) - (b Way) Way {
	return Way(int(a) - int(b) - 5)
}

fn main() {
	println(lib.f(Pos{3}, Pos{1}))
}
