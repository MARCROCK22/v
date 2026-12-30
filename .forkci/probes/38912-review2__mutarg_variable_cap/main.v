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
	mut o := ?Point(Point{
		x: 1
	})
	f := fn [mut o] () {
		if o != none {
			g := set
			g(mut o, 5)
			println(o.x)
		}
		println(px(o))
	}
	f()
}
