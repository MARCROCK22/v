struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn clear(mut o ?Point) {
	o = none
}

struct Holder {
mut:
	o ?Point
}

fn main() {
	mut h := Holder{
		o: Point{3}
	}
	if h.o == none {
		return
	}
	clear(mut h.o)
	println(px(h.o))
}
