struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

struct Outer {
	Receiver
}

fn main() {
	o := Outer{}
	println(o.show(1, 2))
}
