fn show() {
	mut o := ?map[string]int({
			'a': 1
		})
	if o != none {
		p := &o
		println(p.len)
	}
}

fn main() {
	show()
}
