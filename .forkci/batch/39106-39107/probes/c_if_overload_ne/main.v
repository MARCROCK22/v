struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}



const x = if Point{1, 0} != Point{1, 5} { 'different' } else { 'same' }

fn main() {
	println(x)
}
