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
	mut a := Vecs([Vec{1}])
	a[0] += Vec{10}
	println(a[0].x)
}
