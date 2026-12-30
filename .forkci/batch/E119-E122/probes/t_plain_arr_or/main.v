fn f(list []int) int {
	o := ?[]int(list)
	v := o or { return 0 }
	return v.len
}

fn main() {
	println(f([1, 2]))
}
