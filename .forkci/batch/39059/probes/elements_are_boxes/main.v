struct Receiver {
	n int = 7
}

struct Holder[T] {
	item T
}

fn (r Receiver) show[T](list ...Holder[T]) string {
	return '${T.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	println(r.show(Holder[int]{1}, Holder[int]{2}))
	println(r.show(Holder[string]{'a'}))
}
