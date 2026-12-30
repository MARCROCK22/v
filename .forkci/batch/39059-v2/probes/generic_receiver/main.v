struct Holder[T] {
	item T
}

fn (h Holder[T]) count[U](list ...U) string {
	return '${T.name} ${U.name} ${list.len}'
}

fn main() {
	println(Holder[int]{1}.count('a', 'b'))
	println(Holder[string]{'a'}.count(1.5))
	h := Holder{
		item: true
	}
	println(h.count(1))
}
