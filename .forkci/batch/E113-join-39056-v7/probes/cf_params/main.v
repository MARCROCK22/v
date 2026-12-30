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

fn (s S) two(k int, name string) string {
	return '${s.n + k}${name}'
}

fn main() {
	h := Holder[string]{'q'}
	$for method in S.methods {
		$for param in method.params {
			f := h.pair[int]
			println(param.name + ' ' + f(1))
		}
	}
}
