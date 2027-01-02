struct Holder[T] {
	value T
}

fn same[T](x T) T {
	return x
}

fn (h Holder[T]) line() string {
	return [1, 2].map(same(h.value)).join('-')
}

fn (h Holder[T]) line_with(x T) string {
	return [1, 2].map(same(x)).join('-')
}

fn main() {
	h := Holder[string]{
		value: 'a'
	}
	println(h.line())
	println(h.line_with('b'))
}
