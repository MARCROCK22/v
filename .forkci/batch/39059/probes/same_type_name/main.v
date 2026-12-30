struct Holder[T] {
	item T
}

fn (h Holder[T]) all[T](list ...T) string {
	return '${T.name} ${list.len}'
}

fn main() {
	h := Holder[int]{1}
	println(h.all(1, 2))
}
