fn show(mut o ?[]string) {
	if o != none {
		println(o)
		println(o.join('-'))
		println('${o[0]}')
	}
}

fn main() {
	mut o := ?[]string(['a', 'b'])
	show(mut o)
}
