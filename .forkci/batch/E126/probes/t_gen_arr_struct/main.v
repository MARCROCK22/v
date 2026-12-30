struct Vec {
	x int
}

fn f[T](list []T) int {
	o := ?[]T(list)
	if o != none {
		return o.len
	}
	return 0
}

fn main() {
	println(f([Vec{
					x: 1
				}]))
}
