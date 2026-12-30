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

fn (a Point) == (b Point) bool {
	return a.y == b.y
}

fn main() {
	p := Point{5, 6} + Point{1, 1} - Point{1, 1}
	println(if p == Point{0, 6} && Point{1, 9} < p { 6 } else { 0 })
	println(lib.run())
}
