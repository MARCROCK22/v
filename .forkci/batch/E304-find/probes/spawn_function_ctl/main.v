fn twice[U](y U) []U {
	return [y, y]
}

fn run[T](x T) {
	t := spawn twice[T](x)
	r := t.wait()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
