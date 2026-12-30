fn diff[T](a T, b T) T {
	return a - -b
}

fn main() {
	println(diff(5, 3))
	println(diff(1.5, 0.5))
	println(diff(i64(1), 2))
}
