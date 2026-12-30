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

fn run(mut p ?Point, f fn (mut a ?Point)) {
	f(mut p)
}

fn main() {
	mut p := ?Point(Point{
			x: 1
		})
	run(mut p, fn (mut a ?Point) {
			h := fn [a] () int {
				return px(a)
			}
			println(h())
			a = Point{
				x: 8
			}
		})
	println(px(p))
}
