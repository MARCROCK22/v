fn f[T](list []T) int {
	o := ?[]T(list)
	g := fn [o] () int {
		if o != none {
			return o.len
		}
		return 0
	}
	return g()
}

fn main() {
	println(f([1, 2]))
}
