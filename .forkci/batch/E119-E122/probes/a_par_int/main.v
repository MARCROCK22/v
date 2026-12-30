fn show(mut o ?int) {
	if o != none {
		p := &o
		println(*p)
	}
}

fn main() {
	mut o := ?int(3)
	show(mut o)
}
