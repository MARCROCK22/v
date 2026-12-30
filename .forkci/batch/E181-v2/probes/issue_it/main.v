fn id[U](x U) U {
	return x
}

fn run[T](x T) {
	ys := [x].map(id(it))
	println(ys)
}

fn main() {
	run('s')
}
