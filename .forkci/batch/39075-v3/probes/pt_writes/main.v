fn show(mut o ?[]int) {
	if o != none {
		o << 2
		println(o)
		o[0] = 5
		println('${o}')
		o = [7, 8]
		println(o)
		println('${o}')
	}
}

fn main() {
	mut o := ?[]int([1])
	show(mut o)
}
