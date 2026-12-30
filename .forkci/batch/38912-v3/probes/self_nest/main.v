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

fn twice(x int) int {
	return x * 2
}

fn text(o ?int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn par(p ?int) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o += o
				o += twice(o)
				println(o)
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?int(3)
	par(o)

}
