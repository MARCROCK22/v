fn show(mut o ?map[string]int) {
	if o != none {
		p := &o
		println(p.len)
	}
}

fn main() {
	mut o := ?map[string]int({
			'a': 1
		})
	show(mut o)
}
