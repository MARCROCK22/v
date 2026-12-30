struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](first T, list ...T) string {
	return '${T.name} ${first} ${list}'
}

fn main() {
	r := Receiver{}
	println(r.show(1, 2, 3))
	println(r.show('a'))
}
