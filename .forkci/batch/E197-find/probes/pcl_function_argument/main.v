fn kind[A](a A) string {
	return A.name
}

fn main() {
	println((kind[int])(1))
}
