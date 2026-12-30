fn show(mut o ?[][]int) {
	if o != none {
		println(o)
		println(o[1])
		println('${o[1]} ${o[1][0]}')
	}
}

fn main() {
	mut o := ?[][]int([[1], [2, 3]])
	show(mut o)
}
