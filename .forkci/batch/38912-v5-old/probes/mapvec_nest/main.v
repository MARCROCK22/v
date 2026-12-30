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

fn text(o ?map[string]Vec) string {
	v := (o or { return 'none' }).clone()
	a := v['a']
	return '${a.x} ${a.y} ${v.len}'
}

fn par(p ?map[string]Vec) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o['a'].x = 5
				o['a'].x += 2
				o['a'].y++
				o['a'] += Vec{1, 1}
				o['n'].x = 3
				println(o['a'].x)
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?map[string]Vec({
			'a': Vec{1, 2}
		})
	par(o)

}
