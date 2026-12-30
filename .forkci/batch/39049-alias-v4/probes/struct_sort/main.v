import units

struct Pos {
	x int
	y int
}

fn (a Pos) + (b Pos) Pos {
	return Pos{a.x + b.x, a.y + b.y}
}

fn (a Pos) < (b Pos) bool {
	return a.x < b.x
}

type Degree = Pos

fn main() {
	l := units.sorted([Degree(Pos{2, 1}), Degree(Pos{3, 1}), Degree(Pos{1, 1})])
	println(l.map(Pos(it).x))
}
