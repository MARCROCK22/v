fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

fn list[U](x U) []U {
	return [x]
}

fn run[T](x T) string {
	return list(x).map(name(it))[0]
}

fn main() {
	println(run(1))
}
