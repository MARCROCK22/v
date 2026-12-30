struct Holder[T] {
	item T
}

fn (h Holder[T]) count[U](list ...U) string {
	return '${T.name} ${U.name} ${list.len}'
}

fn (h Holder[T]) again() string {
	return h.count(h.item, h.item)
}

fn main() {
	println(Holder[int]{1}.again())
	println(Holder[string]{'a'}.again())
}
