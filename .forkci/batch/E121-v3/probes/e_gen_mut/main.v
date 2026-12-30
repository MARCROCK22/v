fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](mut o ?[]T) {
	if o != none {
		show(o[0])
	}
}

fn main() {
	mut all := ?[]int([1, 2])
	run(mut all)
}
