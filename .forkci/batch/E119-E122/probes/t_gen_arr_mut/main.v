fn f[T](list []T) int {
	mut o := ?[]T(list)
	if o != none {
		return o.len
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
