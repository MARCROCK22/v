fn count[T](values []T) int {
	return values.len
}

fn main() {
	println(count([fn (a int) int {
		return a + 1
	}]))
}
