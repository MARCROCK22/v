import units

struct Pos {
mut:
	x int
	y int
}

type MyDegree = Pos

fn (d MyDegree) sum() int {
	return d.x + d.y
}

fn (mut d MyDegree) grow() {
	d.x++
}

fn main() {
	println(units.call(MyDegree(Pos{1, 2})))
}
