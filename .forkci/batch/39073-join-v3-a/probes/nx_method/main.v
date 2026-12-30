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

struct Changer {
	by int
}

fn (c Changer) run(mut o ?Point) int {
	if o != none {
		o = Point{
			x: o.x + c.by
		}
		return o.x
	}
	return -1
}

fn main() {
	mut o := ?Point(Point{
			x: 1
		})
	c := Changer{
		by: 5
	}
	if o != none {
		println(c.run(mut o))
		println(o.x)
	}
	println(px(o))
}
