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

struct Box {
	mut:
	l ?Meters
}

fn (mut b Box) add() {
	if b.l != none {
		b.l += Meters(2)
	}
}

fn main() {
	mut b := Box{
		l: Meters(1)
	}
	if b.l != none {
		b.l += Meters(2)
	}
	b.add()
	println(int(b.l or { Meters(-1) }))
	mut a := [?Meters(Meters(1))]
	if a[0] != none {
		a[0] += Meters(2)
	}
	println(int(a[0] or { Meters(-1) }))
}
