struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Vecs = []Vec

fn add(mut o ?Vecs) {
	if o != none {
		o[0] += Vec{10}
	}
}

fn main() {
	mut o := ?Vecs(Vecs([Vec{1}]))
	add(mut o)
	if o != none {
		println(o[0].x)
	}
}
