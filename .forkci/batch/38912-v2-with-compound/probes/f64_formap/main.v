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

fn text(o ?f64) string {
	v := o or { return 'none' }
	return '${v}'
}

fn main() {
	mut all := {
		'k': ?f64(1.5)
	}
	for _, mut o in all {
		if o != none {
			o += 1
			o *= 2
			println(o)
		}
	}
	for _, o in all {
		println(text(o))
	}

}
