struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Vecs = []Vec

fn add(mut l Vecs) {
	l[0] += Vec{10}
}

fn main() {
	mut a := Vecs([Vec{1}])
	add(mut a)
	println(a[0].x)
}
