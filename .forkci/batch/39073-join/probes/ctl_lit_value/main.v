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
	f := fn (b ?Point) {
		mut a := b
		h := fn [a] () int {
			return px(a)
		}
		g := fn [mut a] () int {
			a = none
			return px(a)
		}
		println(h())
		println(g())
	}
	f(Point{
			x: 1
		})
	f(none)
}
