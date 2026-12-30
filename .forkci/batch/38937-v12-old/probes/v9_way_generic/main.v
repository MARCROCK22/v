import m

fn make[T]() T {
	return T{}
}

fn main() {
	println(make[m.Box]().n.get())
}
