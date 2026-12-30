struct Vec {
mut:
	x int
}

fn add[T](list []T, v T) {
	o := ?[]T(list)
	if o != none {
		println(o.len + v.x)
	}
}

fn main() {
	add([Vec{1}], Vec{10})
}
