struct Vec {
	mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn (a Vec) - (b Vec) Vec {
	return Vec{a.x - b.x}
}

fn (a Vec) * (b Vec) Vec {
	return Vec{a.x * b.x}
}

fn main() {
	mut o := ?[]Vec([Vec{10}])
	if o != none {
		o[0] *= Vec{1}
		println(o[0].x)
	}
}
