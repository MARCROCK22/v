fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	t := spawn pair(x)
	println(t.wait())
	u := spawn pair[T](x)
	r := u.wait()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
