struct Holder[T] {
	item T
}

fn (h Holder[T]) count[U](list ...U) string {
	return '${T.name} ${U.name} ${list.len}'
}

fn main() {
	h := &Holder[int]{1}
	println(h.count('a'))
}
