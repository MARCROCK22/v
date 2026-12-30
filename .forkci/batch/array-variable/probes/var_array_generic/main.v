fn call[T](array fn (T) T, x T) T {
	return array(x)
}

fn main() {
	println(call(fn (s string) string {
		return s + '!'
	}, 'a'))
}
