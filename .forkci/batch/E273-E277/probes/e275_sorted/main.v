fn name[U](_ U) string {
	return U.name
}

fn run[T](xs []T) string {
	return xs.sorted(a < b).map(name(it))[0]
}

fn main() {
	println(run([1, 3]))
}
