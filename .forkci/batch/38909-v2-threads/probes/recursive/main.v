fn grow[T](x T, n int) []T {
	if n == 0 {
		return [x]
	}
	t := spawn grow(x, n - 1)
	mut r := t.wait()
	r << x
	return r
}

fn main() {
	println(grow(1, 1))
	println(grow('s', 1))
}
