fn call[T](any fn (T) T, x T) T {
	return any(x)
}

fn main() {
	println(call(fn (s string) string {
		return s + '!'
	}, 'a'))
}
