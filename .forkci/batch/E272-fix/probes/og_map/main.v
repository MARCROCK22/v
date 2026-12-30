struct Vec {
mut:
	x int
}

fn add[T](list []T, v T) {
	o := ?map[string]T({
		'a': list[0]
	})
	if o != none {
		println(o.len + v.x)
	}
}

fn main() {
	add([Vec{1}], Vec{10})
}
