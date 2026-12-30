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

fn yes() bool {
	return true
}

const x = if yes() {
	mut p := Point{1, 2}
	p += point(1) or { Point{10, 20} }
	p += point(4) or { Point{} }
	p.x * 100 + p.y
} else {
	0
}

fn main() {
	println(x)
}
