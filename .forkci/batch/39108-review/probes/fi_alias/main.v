struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Vecs = []Vec

struct Box {
mut:
	o ?Vecs
}

fn main() {
	mut b := Box{
		o: Vecs([Vec{1}])
	}
	if b.o != none {
		b.o[0] += Vec{10}
		println(b.o[0].x)
	}
}
