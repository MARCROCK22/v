fn generic() int {
	return 3
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(generic())
	println(id(1))
}
