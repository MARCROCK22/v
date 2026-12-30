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

fn h_outer_it[T](_ W, ys []string, xs []T) [][]string {
	return ys.map(xs.map(|x| both(x, it)))
}

fn h_outer_param[T](_ W, ys []string, xs []T) [][]string {
	return ys.map(|y| xs.map(|x| both(x, y)))
}

fn h_same_param[T](_ W, ys []string, xs []T) [][]string {
	return ys.map(|x| xs.map(|x| kind(x)))
}

fn h_in_it[T](_ W, ys []string, xs []T) [][]string {
	return ys.map(|y| xs.map(both(it, y)))
}

fn h_after[T](_ W, xs []T) []string {
	return xs.map(|x| xs.map(|x| kind([x])).len.str() + kind(x))
}

fn h_in_filter[T](_ W, xs []T) int {
	return xs.filter(|x| xs.any(|y| both(x, y) == 'int int')).len
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + h_outer_it(w, ['a'], [1]).str())
	println('2 ' + h_outer_it(w, ['a'], [1.5]).str())
	println('3 ' + h_outer_param(w, ['a'], [1]).str())
	println('4 ' + h_same_param(w, ['a'], [1]).str())
	println('5 ' + h_in_it(w, ['a'], [1]).str())
	println('6 ' + h_after(w, [1]).str())
	println('7 ' + h_in_filter(w, [1, 2]).str())
	println('8 ' + h_in_filter(w, [1.5]).str())
}
