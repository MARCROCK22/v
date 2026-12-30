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

type Vecs = []Vec

fn main() {
	mut o := ?Vecs(Vecs([Vec{1}]))
	if o != none {
		o[0] += Vec{10}
		println(o[0].x)
	}
}
