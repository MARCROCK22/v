fn show[T](x T) {
	println(x)
}

fn run[T](x T) {
	ts := [spawn show(x), spawn show(x)]
	ts.wait()
}

fn main() {
	run(1)
	run('s')
}
