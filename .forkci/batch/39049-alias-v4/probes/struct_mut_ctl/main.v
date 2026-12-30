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

type MyDegree = Pos

fn main() {
	mut d := MyDegree(Pos{1, 1})
	println(units.grow(mut d, MyDegree(Pos{2, 2})))
	println(Pos(d).x)
}
