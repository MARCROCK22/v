struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}



const x = match true {
	Point{1, 0} == Point{2, 0} { 'two' }
	Point{1, 0} == Point{1, 5} { 'one' }
	else { 'none' }
}

fn main() {
	println(x)
}
