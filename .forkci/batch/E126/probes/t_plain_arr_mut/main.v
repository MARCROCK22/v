fn f(list []int) int {
	mut o := ?[]int(list)
	if o != none {
		return o.len
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
