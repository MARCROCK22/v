struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

struct S {
	n int
}

fn (s S) one() int {
	return s.n
}

fn (s S) two(k int) int {
	return s.n + k
}

fn main() {
	h := Holder[string]{'q'}
	$for method in S.methods {
		f := h.pair[int]
		println(method.name + ' ' + f(1))
	}
}
