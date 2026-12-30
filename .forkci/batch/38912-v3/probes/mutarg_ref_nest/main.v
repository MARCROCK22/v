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

fn par(p ?&Vec) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				change(mut o)
				println(text(o))
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?&Vec(&Vec{1, 2})
	par(o)

}
