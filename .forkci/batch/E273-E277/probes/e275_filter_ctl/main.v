fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

fn run[T](xs []T) string {
	return xs.filter(true).map(name(it))[0]
}

fn main() {
	println(run([1]))
}
