fn f[T](list []T) int {
	o := if list.len > 1 {
		?[]T(list)
	} else {
		?[]T(none)
	}
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
