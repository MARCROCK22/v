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
	mut l := [?Point(Point{1}), ?Point(Point{2})]!
	if l[1] != none {
		change(mut l[1])
	}
	println(px(l[0]))
	println(px(l[1]))
}
