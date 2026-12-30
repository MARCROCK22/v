import lib

struct Point {
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x}
}

fn main() {
	p := lib.Pair[Point]{
		a: Point{1}
		b: Point{2}
	}
	println(p.diff().x)
}
