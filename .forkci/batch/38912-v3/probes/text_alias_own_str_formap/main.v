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

type Num = int

fn (n Num) str() string {
	return 'num ${int(n)}'
}

fn text(o ?Num) string {
	return if o == none { 'none' } else { 'some' }
}

fn main() {
	mut all := {
		'k': ?Num(Num(3))
	}
	for _, mut o in all {
		if o != none {
			println(o.str())
		}
	}
	for _, o in all {
		println(text(o))
	}

}
