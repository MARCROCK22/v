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
	mut d := Degree(Pos{1, 1})
	println(units.grow(mut d, Degree(Pos{2, 2})))
	println(Pos(d).x)
}
