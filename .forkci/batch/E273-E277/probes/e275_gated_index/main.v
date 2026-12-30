fn name[U](_ U) string {
	return U.name
}

fn run[T](xs []T) string {
	return xs.reverse().map(name(it))#[..1][0]
}

fn main() {
	println(run([1, 3]))
}
