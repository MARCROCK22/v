struct Point {
	x int
}

fn point() ?&Point {
	return &Point{4}
}

fn run(x ?&Point) {
	if x != none {
		println(x.x)
	}
}

fn main() {
	run(point())
}
