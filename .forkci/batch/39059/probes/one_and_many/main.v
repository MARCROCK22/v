struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

fn main() {
	r := Receiver{}
	println(r.show(1))
	println(r.show('a', 'b', 'c'))
	println(r.show(1.5, 2.5))
	println(r.show(true))
	println(r.show(`x`))
}
