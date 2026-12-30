fn f(list []int) int {
	o := if list.len > 1 {
		?[]int(list)
	} else {
		?[]int(none)
	}
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
