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

fn set(mut o ?Point, x int) {
	o = Point{
		x: x
	}
}

fn main() {
	mut o := ?Point(Point{
			x: 1
		})
	if o != none {
		set(mut o, o.x + 10)
		println(o.x)
		o.x++
		add(mut o, o.x)
		o.move(1)
		println(o.x)
	}
	println(px(o))
}
