struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](name string, list ...T) string {
	return '${name} ${T.name} ${list}'
}

fn main() {
	r := Receiver{}
	println(r.show('n', 1, 2))
	println(r.show('n', 'a'))
}
