struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

fn main() {
	println(Receiver{}.show(1, 2))
}
