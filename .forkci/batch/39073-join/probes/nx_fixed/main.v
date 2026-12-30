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

fn set(mut o ?[2]int) {
	o = [7, 8]!
}

fn main() {
	mut o := ?[2]int([1, 2]!)
	if o != none {
		set(mut o)
		println(o[1])
	}
	if v := o {
		println(v[0])
	}
}
