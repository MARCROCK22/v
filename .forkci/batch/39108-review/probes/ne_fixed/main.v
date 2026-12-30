struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn main() {
	mut o := ?[2][2]Vec([[Vec{1}, Vec{2}]!, [Vec{3}, Vec{4}]!]!)
	if o != none {
		o[1][0] += Vec{10}
		println(o[1][0].x)
	}
}
