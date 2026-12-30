fn f(list []int) int {
	mut o := ?[]int(none)
	o = list
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
