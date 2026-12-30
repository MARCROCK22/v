struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Vecs = []Vec

fn (a Vecs) - (b Vecs) Vecs {
	return Vecs([Vec{a.len - b.len}])
}

fn main() {
	mut a := Vecs([Vec{1}, Vec{2}])
	a[0] += Vec{10}
	b := a - Vecs([Vec{5}])
	println(a[0].x)
	println(b[0].x)
}
