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

type Counts = map[string]int

fn text(o ?Counts) string {
	return if o == none { 'none' } else { 'some' }
}

fn main() {
	mut all := {
		'k': ?Counts(Counts({
					'a': 1
				}))
	}
	for _, mut o in all {
		if o != none {
			o['a'] += 2
			o['a']++
			println(o['a'])
		}
	}
	for _, o in all {
		println(text(o))
	}

}
