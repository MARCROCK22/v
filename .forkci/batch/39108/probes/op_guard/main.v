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
	if o == none {
		return
	}
	o[0] += Vec{10}
	println(o[0].x)
}
