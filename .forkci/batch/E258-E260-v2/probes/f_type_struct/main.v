struct Point {
	x int
	y int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x, a.y + b.y}
}

fn point(n int) ?Point {
	if n % 2 == 0 {
		return Point{n, 1}
	}
	return none
}

fn value() int {
	mut p := Point{1, 2}
	p += point(1) or { Point{10, 20} }
	p += point(4) or { Point{} }
	return p.x * 100 + p.y
}

fn main() {
	println(value())
}
