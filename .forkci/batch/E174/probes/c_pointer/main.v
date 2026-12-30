struct Point {
	x int
}

fn point() ?&Point {
	return &Point{4}
}

const x = point()

fn run() {
	if x != none {
		println(x.x)
	}
}

fn main() {
	run()
}
