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

fn text(o ?&map[string]int) string {
	return if o == none { 'none' } else { 'some' }
}

fn par(p ?&map[string]int) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o['a'] += 2
				o['a']++
				println(o['a'])
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut q := {
		'a': 1
	}
	mut o := ?&map[string]int(&q)
	par(o)
	println(q['a'])
}
