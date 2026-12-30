struct Point {
mut:
	x int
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

fn main() {
	mut l := [?Point(Point{1}), ?Point(none), ?Point(Point{3})]
	for mut o in l {
		if o != none {
			change(mut o)
		}
	}
	for o in l {
		println(px(o))
	}
}
