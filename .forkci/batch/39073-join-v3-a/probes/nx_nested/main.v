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
	mut a := ?Point(Point{
			x: 1
		})
	mut b := ?Point(Point{
			x: 2
		})
	if a != none {
		if b != none {
			change(mut b)
			add(mut a, 5)
			println(a.x)
			println(b.x)
		}
	}
	println(px(a))
	println(px(b))
}
