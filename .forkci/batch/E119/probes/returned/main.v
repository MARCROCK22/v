fn show(mut o ?[]int) &[]int {
	if o != none {
		return &o
	}
	return &[]int{}
}

fn main() {
	mut o := ?[]int([1, 2])
	println(*show(mut o))
}
