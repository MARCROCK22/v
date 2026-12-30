fn count[T](values []T) int {
	return values.len
}

fn main() {
	name := 'n'
	values := count(['x' name])
	println(values)
}
