fn other(o ?[]string) bool {
	return o == none
}

fn f[T](list []T) int {
	o := ?[]T(list)
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
