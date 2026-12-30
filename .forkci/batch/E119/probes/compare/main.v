fn show(mut o ?[]int) {
	if o != none {
		p := &o
		println(p == &o)
		println(*(&o))
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
