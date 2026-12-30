import lib

struct Pos {
pub:
	x int
}

type Label = string

struct Point {
pub:
	x int
}

fn (a Point) * (b Point) Label {
	return Label('${a.x}${b.x}')
}

fn main() {
	println(lib.f(Point{1}, Point{2}))
}
