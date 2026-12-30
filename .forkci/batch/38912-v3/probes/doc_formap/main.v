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

fn main() {
	mut all := {
		'k': ?Doc(Doc{
				x: 1
				list: [1, 2]
				m: {
					'a': 1
				}
			})
	}
	for _, mut o in all {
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
	}
	for _, o in all {
		println(text(o))
	}

}
