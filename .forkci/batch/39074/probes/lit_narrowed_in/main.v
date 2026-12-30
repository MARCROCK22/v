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
	mut p := ?Point(Point{
			x: 1
		})
	f := fn (mut a ?Point) {
		h := fn [a] () {
			if a != none {
				println(a.x + 1)
			}
			if v := a {
				println(v.x + 2)
			}
		}
		h()
	}
	f(mut p)
	println(px(p))
}
