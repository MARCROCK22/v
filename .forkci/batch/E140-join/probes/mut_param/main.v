import lib

struct Point {
pub:
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x}
}

fn main() {
	mut p := Point{1}
	q := lib.f(mut p, Point{2})
	println('${q.x} ${p.x}')
}
