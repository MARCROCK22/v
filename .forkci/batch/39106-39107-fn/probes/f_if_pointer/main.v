fn yes() bool {
	return true
}

struct Point {
	x int
	y int
}



fn main() {
	x := if yes() { &Point{1, 2} } else { &Point{3, 4} }
	println(x.y)
}
