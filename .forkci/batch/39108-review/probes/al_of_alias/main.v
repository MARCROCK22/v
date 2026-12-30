struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Vecs = []Vec
type More = Vecs

fn main() {
	mut o := ?More(More(Vecs([Vec{1}])))
	if o != none {
		o[0] += Vec{10}
		println(o[0].x)
	}
}
