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

fn text(o ?Doc) string {
	d := o or { return 'none' }
	return '${d.x} ${d.list} ${d.inner.x} ${d.m}'
}

fn par(p ?Doc) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o.x += 5
				o.x++
				o.list << 3
				o.list[0] = 7
				o.list[1] += 4
				o.inner.x = 4
				o.m['b'] = 2
				o.m['a']++
				o.move()
				println('${o.x} ${o.list} ${o.inner.x} ${o.m}')
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?Doc(Doc{
			x: 1
			list: [1, 2]
			m: {
				'a': 1
			}
		})
	par(o)

}
