struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn clear(mut o ?Point) {
	o = none
}

fn step(mut o ?Point) {
	p := o or { return }
	if p.x > 0 {
		o = Point{p.x - 1}
	} else {
		o = none
	}
}

fn main() {
	mut o := ?Point(Point{3})
	mut n := 0
	for o != none && n < 10 {
		step(mut o)
		n++
	}
	println(n)
	println(px(o))
}
