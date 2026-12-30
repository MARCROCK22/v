struct Vec {
mut:
	x int
}

fn add[T](list []T, v T) {
	o := ?T(list[0])
	if o != none {
		println(o.x + v.x)
	}
}

fn main() {
	add([Vec{1}], Vec{10})
}
