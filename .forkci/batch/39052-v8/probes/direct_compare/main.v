fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	v, w := [x], 1
	println(id(v) == [x])
	println(id(w) == 1)
}

fn main() {
	run(1)
	run('s')
}
