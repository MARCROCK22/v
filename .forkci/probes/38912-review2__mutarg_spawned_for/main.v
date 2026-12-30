struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

struct Box {}

fn (b Box) set(mut o ?Point, by int) {
	if o != none {
		o = Point{
			x: o.x + by
		}
	}
}

fn set(mut o ?Point, by int) {
	if o != none {
		o = Point{
			x: o.x + by
		}
	}
}

fn swap(mut a ?Point, mut b ?Point) {
	x := px(a)
	y := px(b)
	a = Point{
		x: y
	}
	b = Point{
		x: x
	}
}

fn main() {
	mut all := [?Point(Point{
		x: 1
	})]
	for mut o in all {
		if o != none {
			t := spawn set(mut o, 5)
			t.wait()
			println(o.x)
		}
	}
	println(px(all[0]))
}
