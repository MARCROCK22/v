struct Point {
	x int
}

fn (p Point) twice() int {
	return p.x * 2
}

fn point() ?Point {
	return Point{4}
}

fn run(x ?Point) {
	if x != none {
		println(x.x)
		println(x.twice())
	}
}

fn main() {
	run(point())
}
