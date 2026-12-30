struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

fn main() {
	r := Receiver{}
	list := [1, 2]
	println(r.show(...list))
	println(r.show(...['a']))
}
