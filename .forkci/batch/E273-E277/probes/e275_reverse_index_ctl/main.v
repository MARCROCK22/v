fn name[U](_ U) string {
	return U.name
}

fn run[T](xs []T) T {
	return xs.reverse()[0]
}

fn main() {
	println(run([1, 3]))
}
