struct Point {
	x int
}

const found = Point{1} in [Point{1}]

fn main() {
	println(found)
}
