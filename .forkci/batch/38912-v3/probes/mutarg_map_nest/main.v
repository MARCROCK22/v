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

fn change(mut o ?map[string]int) {
	o = {
		'b': 2
	}
}

fn text(o ?map[string]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn par(p ?map[string]int) {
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
	mut o := ?map[string]int({
			'a': 1
		})
	par(o)

}
