struct Point {
	x int
}

fn change(mut o ?Point) {
	o = Point{
		x: 40
	}
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn run(mut o ?Point) {
	if o != none {
		change(mut o)
	}
}

fn main() {
	mut o := ?Point(Point{
		x: 1
	})
	run(mut o)
	println(px(o))
}
