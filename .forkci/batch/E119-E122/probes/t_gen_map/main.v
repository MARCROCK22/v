fn f[T](list []T) int {
	o := ?map[string]T({
			'a': list[0]
		})
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
