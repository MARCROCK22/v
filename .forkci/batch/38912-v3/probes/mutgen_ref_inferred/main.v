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

fn set[T](mut o ?T, x T) {
	o = x
}

fn main() {
	mut o := ?&Vec(&Vec{1, 2})
	set(mut o, &Vec{3, 4})
	v := o or { return }
	println(v.x)
}
