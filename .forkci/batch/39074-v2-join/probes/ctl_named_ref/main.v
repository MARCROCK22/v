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

fn rx(o ?&Point) int {
	p := o or { return -1 }
	return p.x
}

fn named(mut a ?&Point) {
	h1 := fn [a] () {
		println(rx(a))
	}
	h1()
	h2 := fn [mut a] () {
		println(rx(a))
	}
	h2()
}

fn main() {
	mut p := ?&Point(&Point{
			x: 1
		})
	named(mut p)
}
