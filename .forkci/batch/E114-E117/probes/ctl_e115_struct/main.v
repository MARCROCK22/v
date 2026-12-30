struct Point {
	x int
}

fn show(o ?Point) {
	if o != none {
		println(o)
	}
}

fn main() {
	show(Point{5})
}
