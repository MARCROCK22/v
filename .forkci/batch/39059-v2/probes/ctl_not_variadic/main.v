struct Receiver {
	n int = 7
}

fn (r Receiver) one[T](x T) string {
	return '${T.name} ${x}'
}

fn (r Receiver) list[T](x []T) string {
	return '${T.name} ${x}'
}

fn (r Receiver) two[A, B](a A, b B) string {
	return '${A.name} ${B.name}'
}

fn main() {
	r := Receiver{}
	println(r.one(1))
	println(r.one([1]))
	println(r.list([1]))
	println(r.two(1, 'a'))
}
