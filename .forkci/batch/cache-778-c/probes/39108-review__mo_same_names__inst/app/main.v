import geo

struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn main() {
	mut o := ?[]geo.Vec([geo.Vec{1}])
	if o != none {
		o[0] += geo.Vec{10}
		println(o[0].x)
	}
	mut p := ?[]Vec([Vec{1}])
	if p != none {
		p[0] += Vec{10}
		println(p[0].x)
	}
}
