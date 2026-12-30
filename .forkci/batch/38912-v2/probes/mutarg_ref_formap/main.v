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

fn change(mut o ?&Vec) {
	o = &Vec{3, 4}
}

fn text(o ?&Vec) string {
	v := o or { return 'none' }
	return '${v.x} ${v.y}'
}

fn main() {
	mut all := {
		'k': ?&Vec(&Vec{1, 2})
	}
	for _, mut o in all {
		if o != none {
			change(mut o)
			println(text(o))
		}
	}
	for _, o in all {
		println(text(o))
	}

}
