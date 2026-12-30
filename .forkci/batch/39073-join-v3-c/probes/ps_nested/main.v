fn show(mut o ?[][]int) {
	if o != none {
		println(o.str())
	}
}

fn main() {
	mut o := ?[][]int([[1], [2, 3]])
	show(mut o)
}
