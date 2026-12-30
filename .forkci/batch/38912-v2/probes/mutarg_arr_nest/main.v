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

fn change(mut o ?[]int) {
	o = [2, 3]
}

fn text(o ?[]int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn par(p ?[]int) {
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
	mut o := ?[]int([1])
	par(o)

}
