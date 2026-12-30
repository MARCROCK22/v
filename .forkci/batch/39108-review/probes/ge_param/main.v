struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn add[T](mut o ?[]T, v T) {
	if o != none {
		o[0] += v
	}
}

fn main() {
	mut o := ?[]Vec([Vec{1}])
	add(mut o, Vec{10})
	if o != none {
		println(o[0].x)
	}
}
