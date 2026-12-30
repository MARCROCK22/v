fn f[T](list []T) int {
	o := ?[2]T([list[0], list[1]]!)
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
