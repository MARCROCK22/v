fn show() {
	mut o := ?string('abc')
	if o != none {
		p := &o
		println(p.len)
	}
}

fn main() {
	show()
}
