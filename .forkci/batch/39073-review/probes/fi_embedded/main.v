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

struct Box {
mut:
	o ?Point
}

struct Outer {
	Box
}

fn main() {
	mut b := Outer{}
	b.o = Point{1}
	if b.o != none {
		change(mut b.o)
	}
	println(px(b.o))
}
