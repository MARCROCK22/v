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

fn set(mut o ?Point, x int) {
	o = Point{x}
}

fn main() {
	mut o := ?Point(Point{3})
	if o != none {
		clear(mut o)
		set(mut o, 7)
		println(o.x)
	}
	println(px(o))
}
