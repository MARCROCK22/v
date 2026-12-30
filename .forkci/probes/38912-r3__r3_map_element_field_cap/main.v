struct Vec {
mut:
	x int
	y int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x, a.y + b.y}
}

fn text(o ?map[string]Vec) string {
	v := (o or { return 'none' }).clone()
	return '${v.len}'
}

fn main() {
	mut o := ?map[string]Vec({'a': Vec{1, 2}})
	f := fn [mut o] () {
		if o != none {
			o['a'].x += 1
			o['a'].y = 7
			println('${o['a'].x} ${o['a'].y}')
		}
		println(text(o))
	}
	f()
	f()
}
