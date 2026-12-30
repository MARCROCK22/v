fn f(list []int) int {
	o := ?[]int(list)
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
