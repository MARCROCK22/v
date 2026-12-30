fn text[T](a ?int, x T) string {
	if a != none {
		return '${a} ${x}'
	}
	return 'none ${x}'
}

fn main() {
	println(text(3, 'a'))
	println(text(none, 'b'))
}
