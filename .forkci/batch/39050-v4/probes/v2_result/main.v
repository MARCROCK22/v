fn wrap[T](x T) ![]T {
	return [x, x]
}

fn run() ! {
	println('${wrap(1)![..1]}')
}

fn main() {
	run()!
}
