fn conv[T, R](values []T, f fn ([]T) R) R {
	return f(values)
}

fn main() {
	n := 1
	println(conv([1, 3], |x| x.map(|y| y + n)))
}
