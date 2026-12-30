fn run[T](x T) {
	println([x].map('${it}'))
}

fn main() {
	run('s')
}
