struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](name string, list ...T) string {
	return '${name} ${T.name} ${list}'
}

fn main() {
	r := Receiver{}
	list := [1, 2]
	println(r.show('n', ...list))
}
