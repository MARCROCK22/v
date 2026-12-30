struct Vec {
mut:
	x int
}

fn (a Vec) / (b Vec) Vec {
	return Vec{a.x / b.x}
}

fn (a Vec) % (b Vec) Vec {
	return Vec{a.x % b.x}
}

fn main() {
	mut o := ?[]Vec([Vec{17}, Vec{17}])
	if o != none {
		o[0] /= Vec{5}
		o[1] %= Vec{5}
		println(o[0].x)
		println(o[1].x)
	}
}
