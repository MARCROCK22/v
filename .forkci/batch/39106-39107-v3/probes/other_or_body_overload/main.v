struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

fn opt_bool() ?bool {
	return none
}

const x = opt_bool() or { Point{1, 0} in [Point{1, 5}] }

fn main() {
	println(x)
}
