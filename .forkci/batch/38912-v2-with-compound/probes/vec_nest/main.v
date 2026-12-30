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

fn text(o ?Vec) string {
	v := o or { return 'none' }
	return '${v.x} ${v.y}'
}

fn par(p ?Vec) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o += Vec{10, 20}
				o *= Vec{2, 1}
				println(o.x)
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?Vec(Vec{1, 2})
	par(o)

}
