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
	mut o := ?Vec(Vec{1})
	if o != none {
		o += Vec{10}
		println(o.x)
		w := o + Vec{1}
		println(w.x)
	}
}
