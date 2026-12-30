struct Vec {
mut:
	x int
}

fn add[T](list []T, v T) {
	mut o := ?[]T(list)
	if o != none {
		o[0].x += v.x
		println(o[0].x)
	}
}

fn main() {
	add([Vec{1}], Vec{10})
}
