type My = string

fn tag[T](x T) T {
	println(T.name)
	return x
}

fn need(s string) string {
	return s
}

fn (m My) loud() string {
	return string(m) + '!'
}

fn show[T](x T) {
	println(need(tag(x).loud()))
	println(need(string(tag(x))))
}

fn main() {
	println(tag('w'))
	show(My('m'))
}
