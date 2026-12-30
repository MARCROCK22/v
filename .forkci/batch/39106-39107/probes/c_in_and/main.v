struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

fn yes() bool {
	return true
}



const x = yes() && Point{1, 0} in [Point{1, 5}]

fn main() {
	println(x)
}
