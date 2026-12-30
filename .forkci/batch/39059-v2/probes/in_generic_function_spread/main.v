struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

fn all[T](list ...T) string {
	r := Receiver{}
	return r.show(...list)
}

fn main() {
	println(all(1, 2))
	println(all('a'))
}
