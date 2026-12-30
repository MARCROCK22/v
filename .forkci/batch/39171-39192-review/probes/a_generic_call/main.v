fn twice[T](x T) T {
	return x + x
}

fn main() {
	values := [
		10
			+ twice[int](1)
			+ 1
	]
	println(values)
}
