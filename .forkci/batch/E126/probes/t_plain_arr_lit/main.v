fn f(list []int) int {
	o := ?[]int([list[0]])
	if o != none {
		return o.len
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
