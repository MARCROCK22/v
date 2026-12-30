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
	mut a := ?Point(Point{
		x: 1
	})
	mut b := ?Point(Point{
		x: 2
	})
	f := fn [mut a, mut b] () {
		if a != none && b != none {
			swap(mut a, mut b)
			println(a.x)
			println(b.x)
		}
	}
	f()
}
