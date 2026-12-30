@[heap]
struct Point {
	x int
}

fn point() ?&Point {
	return &Point{4}
}

fn run(p ?&Point) {
	if p != none && p.x == 4 {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run(point())
}
