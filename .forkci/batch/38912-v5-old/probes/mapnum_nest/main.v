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

fn text(o ?map[int]f64) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn par(p ?map[int]f64) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o[3] += 1
				o[3] *= 2
				println(o[3])
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?map[int]f64({
			3: 1.5
		})
	par(o)

}
