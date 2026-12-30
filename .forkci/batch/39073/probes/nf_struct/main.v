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

struct Holder {
	mut:
	o ?Point
	list ?[]int
}

fn main() {
	mut h := Holder{
		o: Point{
			x: 1
		}
		list: [1]
	}
	if h.o != none {
		change(mut h.o)
		println(h.o.x)
	}
	println(px(h.o))
}
