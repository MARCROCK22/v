fn pair[T](x T) []T {
	return [x, x]
}

fn head[T](t []T) T {
	return t[0]
}

fn run[T](x T) {
	t := pair(x)
	println(head(t))
}

fn main() {
	run(1)
	run('s')
}
