struct Inner {
	mut:
	x int
}

struct Doc {
	mut:
	x int
	list []int
	inner Inner
	m map[string]int
}

fn (mut d Doc) move() {
	d.x += 10
}

struct Vec {
	mut:
	x int
	y int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x, a.y + b.y}
}

fn (a Vec) * (b Vec) Vec {
	return Vec{a.x * b.x, a.y * b.y}
}

fn (mut v Vec) move() {
	v.x += 10
}

struct Box {
	mut:
	v ?Vec
}

fn main() {
	mut b := Box{
		v: Vec{1, 2}
	}
	if b.v != none {
		println(b.v.str() == Vec{1, 2}.str())
	}
	f := fn [mut b] () {
		if b.v != none {
			println(b.v.str() == Vec{1, 2}.str())
		}
	}
	f()
}
