fn conv[T, R](values []T, f fn ([]T) R) R {
	return f(values)
}

fn main() {
	println(conv([1, 3], |x| x.map(|y| y + 1)))
}
