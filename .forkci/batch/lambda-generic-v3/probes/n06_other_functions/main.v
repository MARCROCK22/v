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

fn f_function[T](_ W, xs []T) []string {
	return each(xs, |x| kind(x))
}

fn f_lists[T](_ W, xs [][]T) []string {
	return each(xs, |x| kind(x))
}

fn f_same[T](_ W, xs []T) []T {
	return each(xs, |x| id(x))
}

fn f_method_twice[T](w W, xs []T) []int {
	return each(xs, |x| w.of(w.of(x)))
}

fn f_method_same[T](w W, xs []T) []int {
	return each(xs, |x| w.of(w.same(x)))
}

fn f_function_twice[T](_ W, xs []T) []string {
	return each(xs, |x| kind(id(x)))
}

fn f_both[T](_ W, xs []T, v T) []string {
	return each(xs, |x| both([x], [v]))
}

fn f_infix[T](w W, xs []T) []int {
	return each(xs, |x| w.of(x) + w.of(w.same(x)))
}

fn f_one[T](_ W, x T) string {
	return apply([x], |y| kind(y))
}

fn f_inner_map[T](_ W, xs [][]T) [][]string {
	return each(xs, |x| x.map(|y| kind(y)))
}

fn f_inner_it[T](_ W, xs [][]T) [][]string {
	return each(xs, |x| x.map(kind(it)))
}

fn f_explicit[T](_ W, xs []T) []string {
	return each(xs, |x| kind[T](x))
}

fn f_if[T](_ W, xs [][]T) []string {
	return each(xs, |x| if x.len > 1 { kind(x) } else { kind(x[0]) })
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + f_function(w, [1]).str())
	println('2 ' + f_function(w, [1.5]).str())
	println('3 ' + f_lists(w, [[1]]).str())
	println('4 ' + f_lists(w, [[1.5]]).str())
	println('5 ' + f_same(w, [1]).str())
	println('6 ' + f_same(w, [1.5]).str())
	println('7 ' + f_method_twice(w, [3]).str())
	println('8 ' + f_method_twice(w, [1.5]).str())
	println('9 ' + f_method_same(w, [3]).str())
	println('10 ' + f_method_same(w, [1.5]).str())
	println('11 ' + f_function_twice(w, [3]).str())
	println('12 ' + f_function_twice(w, [1.5]).str())
	println('13 ' + f_both(w, [3], 4).str())
	println('14 ' + f_both(w, [1.5], 2.5).str())
	println('15 ' + f_infix(w, [3]).str())
	println('16 ' + f_infix(w, [1.5]).str())
	println('17 ' + f_one(w, 1).str())
	println('18 ' + f_one(w, 'a').str())
	println('19 ' + f_inner_map(w, [[1]]).str())
	println('20 ' + f_inner_map(w, [[1.5]]).str())
	println('21 ' + f_inner_it(w, [[1]]).str())
	println('22 ' + f_inner_it(w, [[1.5]]).str())
	println('23 ' + f_explicit(w, [1]).str())
	println('24 ' + f_explicit(w, [1.5]).str())
	println('25 ' + f_if(w, [[1], [1, 2]]).str())
}
