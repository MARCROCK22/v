struct Receiver {
	n int = 7
}

fn nothing() {}

fn (r Receiver) many[T](list ...T) int {
	return list.len
}

fn main() {
	r := Receiver{}
	println(r.many(nothing()))
}
