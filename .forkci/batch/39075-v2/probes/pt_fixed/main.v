fn show(mut o ?[2]int) {
	if o != none {
		println(o)
		println('${o}')
		println(o[1])
	}
}

fn main() {
	mut o := ?[2]int([1, 2]!)
	show(mut o)
}
