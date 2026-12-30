struct W {
	n int
}

fn (w W) of[U](value U) int {
	return w.n * int(value)
}

fn (w W) name[U](_ U) string {
	return U.name
}

fn (w W) same[U](value U) U {
	return value
}

fn (w W) kind[T](_ T) string {
	return T.name
}

fn kind[T](_ T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn both[T, U](_ T, _ U) string {
	return T.name + ' ' + U.name
}

fn each[A, B](values []A, f fn (A) B) []B {
	mut out := []B{}
	for value in values {
		out << f(value)
	}
	return out
}

fn apply[T, R](value T, f fn (T) R) R {
	return f(value)
}

struct Box[T] {
	v T
}

type Id = int

fn k_boxes[T](_ W, xs []Box[T]) []string {
	return xs.map(|b| kind(b.v))
}

fn k_box[T](_ W, xs []Box[T]) []T {
	return xs.map(|b| id(b).v)
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + k_boxes(w, [Box[int]{1}]).str())
	println('2 ' + k_boxes(w, [Box[f64]{1.5}]).str())
	println('3 ' + k_box(w, [Box[int]{1}]).str())
}
