struct Label {
	text string
}

fn show[T](value T) string {
	return 'show ${value}'
}

fn (a Label) + (b Label) Label {
	return Label{show(a.text + b.text)}
}

fn (a Label) upper() string {
	return a.text.to_upper()
}

fn main() {
	println(show(1))
	a := Label{'a'}
	b := Label{'b'}
	println((a + b).upper())
}
