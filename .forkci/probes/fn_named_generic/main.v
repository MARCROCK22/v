fn generic() string {
	return 'mine'
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(generic())
	println(id(3))
}
