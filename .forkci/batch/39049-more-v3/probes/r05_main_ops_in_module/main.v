import lib

struct Point {
	x int
	y int
}

fn (a Point) + (b Point) Point {
	return Point{100, a.y + b.y}
}

fn (a Point) - (b Point) Point {
	return Point{200, a.y - b.y}
}

fn (a Point) < (b Point) bool {
	return a.y > b.y
}

fn main() {
	p := lib.all(Point{1, 2}, Point{2, 3})
	println('${p.x} ${p.y}')
	println(lib.sorted([Point{1, 2}, Point{2, 3}])[0].y)
	q := lib.all(lib.Point{1, 2}, lib.Point{2, 3})
	println('${q.x} ${q.y}')
}
