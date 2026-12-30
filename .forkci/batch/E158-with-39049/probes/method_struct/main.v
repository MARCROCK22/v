import units

struct Pos {
mut:
	x int
	y int
}

type Degree = Pos

fn (d Degree) sum() int {
	return d.x + d.y
}

fn (mut d Degree) grow() {
	d.x++
}

fn main() {
	println(units.call(Degree(Pos{1, 2})))
}
