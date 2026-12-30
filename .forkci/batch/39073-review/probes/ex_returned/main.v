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

fn f(mut b Box) int {
	if b.o != none {
		return add(mut b.o, 5)
	}
	return 0
}

struct Box {
mut:
	o ?Point
}

fn main() {
	mut b := Box{Point{1}}
	println(f(mut b))
	println(px(b.o))
}
