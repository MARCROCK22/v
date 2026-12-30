fn show(mut o ?[]int) {
	if o != none {
		println(o[0])
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
