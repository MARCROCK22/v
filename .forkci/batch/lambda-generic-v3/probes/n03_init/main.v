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

fn c_index[T](_ W, _ T) []string {
	return []string{len: 2, init: kind(index)}
}

fn c_it[T](_ W, _ T) []string {
	return []string{len: 2, init: kind(it)}
}

fn c_method[T](w W, _ T) []string {
	return []string{len: 2, init: w.name(index)}
}

fn c_same[T](_ W, _ T) []int {
	return []int{len: 3, init: id(index)}
}

fn c_twice[T](w W, _ T) []int {
	return []int{len: 3, init: w.of(w.of(index)) + id(index)}
}

fn c_param[T](_ W, x T) []string {
	return []string{len: 1, init: both(index, x)}
}

fn c_len[T](_ W, x T) string {
	index := [x]
	ks := []string{len: index.len, cap: id(index).len, init: kind(index)}
	return '${ks} ${kind(index)}'
}

fn c_len_after[T](_ W, x T) string {
	index := [x]
	ks := []string{init: kind(index), len: id(index).len}
	return '${ks} ${kind(index)}'
}

fn c_list[T](_ W, x T) [][]T {
	return [][]T{len: 2, init: []T{len: id(index), init: id(x)}}
}

fn c_nested[T](_ W, _ T) [][]string {
	return [][]string{len: 2, init: []string{len: id(index), init: kind(index)}}
}

fn c_fixed[T](_ W, _ T) string {
	ks := [2]string{init: kind(index)}
	return '${ks}'
}

fn c_lambda[T](_ W, xs []T) [][]string {
	return [][]string{len: 1, init: xs.map(|x| both(x, index))}
}

fn c_plain[T](_ W, x T) []T {
	return []T{len: 2, init: x}
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + c_index(w, 1).str())
	println('2 ' + c_index(w, 'a').str())
	println('3 ' + c_it(w, 'a').str())
	println('4 ' + c_method(w, 'a').str())
	println('5 ' + c_same(w, 'a').str())
	println('6 ' + c_twice(w, 'a').str())
	println('7 ' + c_param(w, 'a').str())
	println('8 ' + c_len(w, 'a').str())
	println('9 ' + c_len_after(w, 'a').str())
	println('10 ' + c_list(w, 'a').str())
	println('11 ' + c_nested(w, 'a').str())
	println('12 ' + c_fixed(w, 'a').str())
	println('13 ' + c_lambda(w, ['a']).str())
	println('14 ' + c_plain(w, 'a').str())
}
