fn show(mut o ?[]int) {
	if o != none {
		println(o.str())
		println(o.str().len)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
