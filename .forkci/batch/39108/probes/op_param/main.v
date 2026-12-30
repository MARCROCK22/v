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

fn add(mut o ?[]Vec) {
	if o != none {
		o[0] += Vec{10}
	}
}

fn main() {
	mut o := ?[]Vec([Vec{1}])
	add(mut o)
	if v := o {
		println(v[0].x)
	}
}
