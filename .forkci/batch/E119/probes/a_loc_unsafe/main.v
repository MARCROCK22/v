fn show() {
	mut o := ?[]int([1, 2])
	if o != none {
		p := unsafe { &o }
		println(*p)
	}
}

fn main() {
	show()
}
