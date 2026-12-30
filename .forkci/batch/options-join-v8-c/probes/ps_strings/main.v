fn show(mut o ?[]string) {
	if o != none {
		println(o.str())
	}
}

fn main() {
	mut o := ?[]string(['a', 'b'])
	show(mut o)
}
