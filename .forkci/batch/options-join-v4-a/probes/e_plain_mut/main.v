fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run(mut o ?[]int) {
	if o != none {
		show(o[0])
	}
}

fn main() {
	mut all := ?[]int([1, 2])
	run(mut all)
}
