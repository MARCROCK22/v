fn sub[T](a T, b T) T {
	return a - -b
}

fn main() {
	println(sub(7, 2))
	println(sub(1.5, 0.5))
}
