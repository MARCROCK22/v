struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

fn all[T](x T) string {
	r := Receiver{}
	return r.show(x, x)
}

fn main() {
	println(all(1))
	println(all('a'))
}
