fn f(list []int) int {
	o := ?[]int(list)
	if o != none {
		return o.len
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
