type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) own[T]() string {
	return T.name
}

fn (h Holder[T]) both[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) both2[U, T](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) conv[U]() string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) zero[U]() U {
	return U{}
}

struct Pt {
	x int
	y string
}

fn c1[A](_ A) string {
	h := Holder[string]{'q'}
	f := fn [h] () string {
		return h.names[string, int](1)
	}
	return f()
}

fn c2[A](_ A) []string {
	h := Holder[string]{'q'}
	mut res := []string{}
	$for f in A.fields {
		res << h.names[string, int](1)
		res << h.names[int](1)
	}
	return res
}

fn c3[A](a A) string {
	h := Holder[string]{'q'}
	$if A is int {
		return h.names[string, int](1)
	} $else {
		return h.names[string, A](a)
	}
}

fn c4[A](_ A) []string {
	h := Holder[string]{'q'}
	return [1, 2].map(h.names[string, int](it))
}

fn main() {
	println(c1(1.5))
	println(c2(Pt{}))
	println(c3(1))
	println(c3(1.5))
	println(c4(true))
}
