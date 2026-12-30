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

fn add[T](o ?T, x T) T {
	mut c := o
	if c != none {
		c += x
		return c
	}
	return x
}

fn main() {
	println(int(add(?Meters(Meters(1)), Meters(2))))
	println(add(?int(1), 2))
	println(add(?string('a'), 'b'))
	println(add(?Vec(Vec{1, 2}), Vec{3, 4}).x)
}
