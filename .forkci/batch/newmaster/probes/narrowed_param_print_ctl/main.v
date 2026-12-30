fn show(o ?[]int) {
	if o != none {
		println(o)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(o)
	if o != none {
		println(o)
	}
}
