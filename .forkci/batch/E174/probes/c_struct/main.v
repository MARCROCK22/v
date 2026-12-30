struct Point {
	x int
}

fn (p Point) twice() int {
	return p.x * 2
}

fn point() ?Point {
	return Point{4}
}

const x = point()

fn run() {
	if x != none {
		println(x.x)
		println(x.twice())
	}
}

fn main() {
	run()
}
