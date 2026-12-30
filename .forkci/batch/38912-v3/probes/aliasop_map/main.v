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

type Meters = int

fn (a Meters) + (b Meters) Meters {
	return Meters(int(a) + int(b) + 100)
}

fn (a Meters) * (b Meters) Meters {
	return Meters(int(a) * int(b) + 1000)
}

fn main() {
	mut m := {
		'k': ?Meters(Meters(1))
	}
	if m['k'] != none {
		m['k'] += Meters(2)
	}
	println(int(m['k'] or { Meters(-1) }))
}
