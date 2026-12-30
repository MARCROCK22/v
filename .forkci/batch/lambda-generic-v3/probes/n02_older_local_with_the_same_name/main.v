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

fn b_map[T](w W, xs []T) string {
	x := [`r`]
	_ = w
	ks := xs.map(|x| kind(x))
	return '${ks} ${kind(x)}'
}

fn b_map_method[T](w W, xs []T) string {
	x := [`r`]
	_ = w
	ks := xs.map(|x| w.kind(x))
	return '${ks} ${kind(x)}'
}

fn b_map_name[T](w W, xs []T) string {
	x := [`r`]
	_ = w
	ks := xs.map(|x| w.name(x))
	return '${ks} ${kind(x)}'
}

fn b_each[T](w W, xs []T) string {
	x := [`r`]
	_ = w
	ks := each(xs, |x| kind(x))
	return '${ks} ${kind(x)}'
}

fn b_each_method[T](w W, xs []T) string {
	x := [`r`]
	_ = w
	ks := each(xs, |x| w.name(x))
	return '${ks} ${kind(x)}'
}

fn b_chain[T](w W, xs []T) string {
	x := [`r`]
	_ = w
	ks := xs.map(|x| id(x)).map(|x| kind(x))
	return '${ks} ${kind(x)}'
}

fn b_each_twice[T](w W, xs []T) string {
	x := [`r`]
	_ = w
	ks := each(each(xs, |x| id(x)), |x| kind(x))
	return '${ks} ${kind(x)}'
}

fn b_filter[T](_ W, xs []T) string {
	x := [`r`]
	ks := xs.filter(|x| kind(x) == 'int')
	return '${ks} ${kind(x)}'
}

fn b_sorted[T](_ W, xs []T) string {
	y := 'a'
	x := [`r`]
	ks := xs.sorted(|x, y| id(y) < id(x))
	return '${ks} ${kind(x)} ${kind(y)}'
}

fn b_parameter[T](_ W, x string, xs []T) string {
	ks := xs.map(|x| kind(x))
	return '${ks} ${kind(x)}'
}

fn b_in_a_loop[T](_ W, xs []T) string {
	mut out := []string{}
	for x in ['a', 'b'] {
		out << kind(x)
		out << xs.map(|x| kind(x))
		out << each(xs, |x| kind(x))
		out << kind(x)
	}
	return out.join(' ')
}

fn b_later_local[T](_ W, xs []T) string {
	ks := xs.map(|x| kind(x))
	x := [`r`]
	return '${ks} ${kind(x)}'
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + b_map(w, [1, 2]).str())
	println('2 ' + b_map(w, [1.5]).str())
	println('3 ' + b_map_method(w, [1, 2]).str())
	println('4 ' + b_map_method(w, [1.5]).str())
	println('5 ' + b_map_name(w, [1, 2]).str())
	println('6 ' + b_map_name(w, [1.5]).str())
	println('7 ' + b_each(w, [1, 2]).str())
	println('8 ' + b_each(w, [1.5]).str())
	println('9 ' + b_each_method(w, [1, 2]).str())
	println('10 ' + b_each_method(w, [1.5]).str())
	println('11 ' + b_chain(w, [1, 2]).str())
	println('12 ' + b_chain(w, [1.5]).str())
	println('13 ' + b_each_twice(w, [1, 2]).str())
	println('14 ' + b_each_twice(w, [1.5]).str())
	println('15 ' + b_filter(w, [1, 2]).str())
	println('16 ' + b_filter(w, [1.5]).str())
	println('17 ' + b_sorted(w, [1, 2]).str())
	println('18 ' + b_sorted(w, [1.5]).str())
	println('19 ' + b_parameter(w, 'a', [1]).str())
	println('20 ' + b_parameter(w, 'a', [1.5]).str())
	println('21 ' + b_in_a_loop(w, [1]).str())
	println('22 ' + b_in_a_loop(w, [1.5]).str())
	println('23 ' + b_later_local(w, [1, 2]).str())
	println('24 ' + b_later_local(w, [1.5]).str())
}
