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

fn (s S) one(f fn (int) string) string {
	return f(s.n)
}

fn main() {
	h := Holder[string]{'q'}
	s := S{3}
	$for method in S.methods {
		f := h.pair[int]
		println(s.$method(f))
	}
}
