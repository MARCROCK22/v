struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

struct Holder[T] {
	item T
}

fn (h Holder[T]) count[U](list ...U) string {
	return '${T.name} ${U.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	println(r.show[int](1, 2))
	println(r.show[string]())
	println(Holder[int]{1}.count[string]('a'))
}
