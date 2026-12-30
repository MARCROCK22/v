struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](x T, names ...string) string {
	return '${T.name} ${names}'
}

fn main() {
	r := Receiver{}
	println(r.show(1))
	println(r.show(1, 'a', 'b'))
	println(r.show('x', ...['a']))
}
