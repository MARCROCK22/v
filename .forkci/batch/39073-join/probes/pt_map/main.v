fn show(mut o ?map[string]int) {
	if o != none {
		println(o)
		println('${o}')
		println(o['a'])
	}
}

fn main() {
	mut o := ?map[string]int({
			'a': 1
		})
	show(mut o)
}
