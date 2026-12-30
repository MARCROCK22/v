fn add[T](list []T) {
	o := ?[]T(list)
	if o != none {
		println(o[0])
	}
}

fn main() {
	add([1, 2])
}
