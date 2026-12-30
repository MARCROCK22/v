struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}



const x = unsafe {
	if Point{1, 0} == Point{1, 5} { 'same' } else { 'different' }
}

fn main() {
	println(x)
}
