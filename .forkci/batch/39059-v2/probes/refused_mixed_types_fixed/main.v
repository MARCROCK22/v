struct Receiver {
	n int = 7
}

fn (r Receiver) two[T](a T, b T) string {
	return '${T.name} ${a} ${b}'
}

fn main() {
	r := Receiver{}
	println(r.two(1, 'a'))
}
