struct Holder[T] {
	item T
}

fn (h Holder[T]) count[U](list ...U) int {
	return list.len
}

fn main() {
	h := Holder[string]{}
	println(h.count('a', 'b'))
}
