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

fn text(o ?string) string {
	return o or { 'none' }
}

fn main() {
	mut all := {
		'k': ?string('a')
	}
	for _, mut o in all {
		if o != none {
			o += 'b'
			o += '${o.len}'
			o += o
			println(o.len)
		}
	}
	for _, o in all {
		println(text(o))
	}

}
