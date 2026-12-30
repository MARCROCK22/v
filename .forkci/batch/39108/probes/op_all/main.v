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
	mut o := ?[]Vec([Vec{1}, Vec{2}])
	if o != none {
		o[0] += Vec{10}
		o[1] -= Vec{1}
		o[1] *= Vec{7}
		println(o[0].x)
		println(o[1].x)
	}
}
