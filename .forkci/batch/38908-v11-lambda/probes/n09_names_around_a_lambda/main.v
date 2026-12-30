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

fn f_smallest[T](w W, lists [][]T) []T {
	_ = w
	return lists.map(|b| b.sorted(|x, y| x < y && w.of(b.len) > 0)[0])
}

fn f_implicit_it[T](w W, lists []T) [][]string {
	_ = w
	return ['ab'].map(lists.map(|x| both(x, it)))
}

fn f_implicit_it_method[T](w W, lists []T) [][]string {
	_ = w
	return ['ab'].map(lists.map(|x| w.name(x) + w.name(it)))
}

fn f_sorted[T](w W, lists [][]T) [][]T {
	_ = w
	return lists.sorted(|l, b| l.sorted(|x, y| w.of(b.len) > 0 && x < y)[0] < b[0])
}

fn f_sorted_kind[T](w W, lists [][]T) [][]T {
	_ = w
	return lists.sorted(|l, b| l.sorted(|x, y| kind(b.len) == 'int' && x < y)[0] < b[0])
}

fn f_sorted_nested[T](w W, lists [][]T) [][]T {
	_ = w
	return lists.sorted(|a, b| a.sorted(|a, y| a < y && b.len > 0)[0] < b.sorted(|x, b| x < b && a.len > 0)[0])
}

fn f_local_it[T](w W, lists []T) []string {
	_ = w
	it := 'abc'
	return lists.map(|x| both(x, it))
}

fn f_local_b[T](w W, lists []T) []T {
	_ = w
	b := 'xyz'
	return lists.sorted(|x, y| x < y && w.of(b.len) > 0)
}

fn f_plain_lists[T](w W, lists []T) int {
	_ = w
	ints := [[3, 1]]
	_ = lists
	return ints.filter(|it| it.any(|x| w.of(it.len) == x + 1)).len
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + f_smallest(w, [[3, 1], [2]]).str())
	println('2 ' + f_smallest(w, [['q', 'c'], ['a']]).str())
	println('3 ' + f_implicit_it(w, [1]).str())
	println('4 ' + f_implicit_it(w, [1.5]).str())
	println('5 ' + f_implicit_it_method(w, [1]).str())
	println('6 ' + f_sorted(w, [[3, 9], [2, 8]]).str())
	println('7 ' + f_sorted(w, [['q'], ['a']]).str())
	println('8 ' + f_sorted_kind(w, [[3, 9], [2, 8]]).str())
	println('9 ' + f_sorted_nested(w, [[9, 3], [8, 2]]).str())
	println('10 ' + f_local_it(w, [1]).str())
	println('11 ' + f_local_it(w, ['a']).str())
	println('12 ' + f_local_b(w, [2, 1]).str())
	println('13 ' + f_plain_lists(w, [1]).str())
}
