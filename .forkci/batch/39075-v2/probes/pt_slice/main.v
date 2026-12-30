fn show(mut o ?[]int) {
	if o != none {
		println(o[1..])
		println('${o[..2]}')
		println(o#[-1..])
	}
}

fn main() {
	mut o := ?[]int([1, 2, 3])
	show(mut o)
}
