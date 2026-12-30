fn kind[A]() string {
	return A.name
}

fn main() {
	println((kind[int])())
}
