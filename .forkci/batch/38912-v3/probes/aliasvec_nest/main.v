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

type Speed = Vec

fn (a Speed) + (b Speed) Speed {
	return Speed(Vec{a.x + b.x + 100, a.y + b.y})
}

fn text(o ?Speed) string {
	v := o or { return 'none' }
	return '${v.x} ${v.y}'
}

fn par(p ?Speed) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o += Speed(Vec{3, 4})
				println(o.x)
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?Speed(Speed(Vec{1, 2}))
	par(o)

}
