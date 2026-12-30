import lib

struct Pos {
pub:
	x int
}

type MyLabel = string

struct Point {
pub:
	x int
}

fn (a Point) * (b Point) MyLabel {
	return MyLabel('${a.x}${b.x}')
}

fn main() {
	println(lib.f(Point{1}, Point{2}))
}
