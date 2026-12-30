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

fn main() {
	mut o := ?Point(Point{
			x: 1
		})
	if o != none {
		n := add(mut o, 1) + add(mut o, 1)
		println(n)
		println([add(mut o, 1)])
	}
	println(px(o))
}
