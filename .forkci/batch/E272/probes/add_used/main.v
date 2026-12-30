struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn add[T](list []T, v T) {
	mut o := ?[]T(list)
	if o != none {
		o[0] += v
		println(o[0].x)
	}
}

fn main() {
	println((Vec{1} + Vec{2}).x)
	add([Vec{1}], Vec{10})
}
