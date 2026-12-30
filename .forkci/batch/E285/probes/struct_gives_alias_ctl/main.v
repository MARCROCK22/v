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

fn f(a Pos, b Pos) int {
	c := a - b
	return int(c - c)
}

fn main() {
	println(f(Pos{3}, Pos{1}))
}
