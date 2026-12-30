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

fn text(o ?[3]int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn par(p ?[3]int) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o[1] = 5
				o[2] += 3
				println(o[1])
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?[3]int([1, 2, 3]!)
	par(o)

}
