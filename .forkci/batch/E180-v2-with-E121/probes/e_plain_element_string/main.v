fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run(o ?[]string) {
	if o != none {
		show(o[0])
	}
}

fn main() {
	run(?[]string(['a']))
}
