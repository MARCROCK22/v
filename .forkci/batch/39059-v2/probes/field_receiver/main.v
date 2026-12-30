struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

struct Outer {
	r Receiver
}

fn main() {
	o := Outer{}
	println(o.r.show(1, 2))
	println([o][0].r.show('a'))
}
