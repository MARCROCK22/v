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

fn maybe(x int) ?int {
	return x
}

fn text(o ?int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn main() {
	mut all := {
		'k': ?int(3)
	}
	for _, mut o in all {
		if o != none {
			o += maybe(4) or { 0 }
			o += if o > 6 { 10 } else { 20 }
			println(o)
		}
	}
	for _, o in all {
		println(text(o))
	}

}
