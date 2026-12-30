fn f[T](list []T) int {
	o := ?[]T(list)
	v := o or { return 0 }
	return v.len
}

fn main() {
	println(f([1, 2]))
}
