fn show(mut o ?[]int) {
	if o != none {
		p := unsafe { &o }
		println(*p)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
