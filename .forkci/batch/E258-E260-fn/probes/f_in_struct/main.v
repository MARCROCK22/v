struct Point {
	x int
	y int
}

fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := Point{
		x: opt(0) or { 5 }
		y: opt(2) or { 6 }
	}
	println('${x.x} ${x.y}')
}
