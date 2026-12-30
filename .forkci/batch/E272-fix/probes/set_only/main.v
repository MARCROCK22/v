struct Vec {
mut:
	x int
}

fn set[T](list []T, v T) {
	mut o := ?[]T(list)
	if o != none {
		o[0] = v
		println(o[0].x)
	}
}

fn main() {
	set([Vec{1}], Vec{10})
}
