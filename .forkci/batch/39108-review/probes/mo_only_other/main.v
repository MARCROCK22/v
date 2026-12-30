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
	println(Vec{4}.x)
}
