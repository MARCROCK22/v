fn convert[T, R](values []T, f fn ([]T) R) R {
	return f(values)
}

fn main() {
	n := 1
	println(convert([1, 3], |values| values.map(|v| v + n)))
}
