struct Vec {
mut:
	x int
	y int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x, a.y + b.y}
}

fn text(o ?[]Vec) string {
	v := (o or { return 'none' }).clone()
	return '${v[0].x} ${v[0].y}'
}

fn main() {
	mut o := ?[]Vec([Vec{1, 2}])
	f := fn [mut o] () {
		if o != none {
			o[0] += Vec{10, 20}
			o[0].y += 5
			println('${o[0].x} ${o[0].y}')
		}
		println(text(o))
	}
	f()
	f()
}
