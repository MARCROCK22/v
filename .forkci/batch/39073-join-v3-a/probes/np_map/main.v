fn text(o ?map[string]int) string {
	if v := o {
		return '${v}'
	}
	return 'none'
}

fn change(mut o ?map[string]int) {
	o = {
		'b': 2
	}
}

fn outer(mut o ?map[string]int) {
	if o != none {
		change(mut o)
		println(o.len)
		println(o['b'])
	}
}

fn main() {
	mut o := ?map[string]int({
			'a': 1
		})
	outer(mut o)
	println(text(o))
	if o != none {
		change(mut o)
		println(o['b'])
	}
}
