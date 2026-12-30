fn show(mut o ?string) {
	if o != none {
		p := &o
		println(p.len)
	}
}

fn main() {
	mut o := ?string('abc')
	show(mut o)
}
