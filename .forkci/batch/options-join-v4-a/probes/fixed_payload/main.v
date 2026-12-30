fn show(mut o ?[2]int) {
	if o != none {
		p := &o
		println(*p)
	}
}

fn main() {
	mut o := ?[2]int([1, 2]!)
	show(mut o)
}
