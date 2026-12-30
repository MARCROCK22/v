fn first[T](values []T) T {
	return values[0]
}

fn main() {
	values := first([4 5])
	println(values)
}
