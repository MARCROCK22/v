struct Holder[T] {
	item T
}

fn (h Holder[T]) many[U](us ...U) int {
	return us.len
}

fn main() {
	h := Holder[string]{}
	println(h.many('a', 'b'))
}
