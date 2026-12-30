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
		mut hs := []fn () int{}
		for i in 0 .. 2 {
			hs << fn [a, i] () int {
				return px(a) + i
			}
		}
		for h in hs {
			println(h())
		}
	}
	f(mut p)
	println(px(p))
}
