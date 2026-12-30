struct Point {
mut:
	x int
}

fn (mut p Point) inc() {
	p.x++
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn main() {
	f := fn (mut o ?Point) {
		if o == none {
			return
		}
		o.inc()
	}
	mut p := ?Point(Point{3})
	f(mut p)
	println(px(p))
	p = none
	f(mut p)
	println(px(p))
}
