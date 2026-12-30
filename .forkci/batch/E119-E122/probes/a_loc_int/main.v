fn show() {
	mut o := ?int(3)
	if o != none {
		p := &o
		println(*p)
	}
}

fn main() {
	show()
}
