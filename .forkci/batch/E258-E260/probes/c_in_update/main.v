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

const x = Point{
	...origin
	y: opt(0) or { 6 }
}

fn main() {
	println('${x.x} ${x.y}')
}
