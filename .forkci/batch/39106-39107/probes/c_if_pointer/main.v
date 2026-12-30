fn yes() bool {
	return true
}

struct Point {
	x int
	y int
}



const x = if yes() { &Point{1, 2} } else { &Point{3, 4} }

fn main() {
	println(x.y)
}
