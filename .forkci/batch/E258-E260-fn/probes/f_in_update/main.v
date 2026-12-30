struct Point {
	x int
	y int
}

const origin = Point{1, 2}

fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := Point{
		...origin
		y: opt(0) or { 6 }
	}
	println('${x.x} ${x.y}')
}
