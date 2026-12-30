struct Point {
	x int
}

fn point() ?Point {
	return Point{4}
}

fn run(x ?Point) {
	if x != none && x.x == 4 {
		println(x.x + 1)
	}
}

fn main() {
	run(point())
}
