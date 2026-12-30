struct Point {
	mut:
	x int
}

fn (mut p Point) move(by int) {
	p.x += by
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn change(mut o ?Point) {
	o = Point{
		x: 40
	}
}

fn add(mut o ?Point, by int) int {
	if o != none {
		o.x += by
		return o.x
	}
	return -1
}

fn clear(mut o ?Point) {
	o = none
}

struct Hook {
	f fn (mut o ?Point) = change
}

fn main() {
	mut o := ?Point(Point{
			x: 1
		})
	f := change
	if o != none {
		f(mut o)
		println(o.x)
	}
	o = Point{
		x: 1
	}
	h := Hook{}
	if o != none {
		h.f(mut o)
		println(o.x)
	}
	println(px(o))
}
