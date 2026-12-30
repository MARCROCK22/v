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

fn a_map[T](_ W, xs [][]T) []string {
	return xs.map(|x| kind(x))
}

fn a_map_method[T](w W, xs [][]T) []string {
	return xs.map(|x| w.kind(x))
}

fn a_map_it[T](_ W, xs [][]T) []string {
	return xs.map(kind(it))
}

fn a_map_plain[T](_ W, xs []T) []string {
	return xs.map(|x| kind(x))
}

fn a_filter[T](_ W, xs [][]T) int {
	return xs.filter(|x| kind(x) == '[]int').len
}

fn a_any[T](_ W, xs [][]T) bool {
	return xs.any(|x| kind(x) == '[]int')
}

fn a_all[T](_ W, xs [][]T) bool {
	return xs.all(|x| kind(x) == '[]int')
}

fn a_count[T](_ W, xs [][]T) int {
	return xs.count(|x| kind(x) == '[]int')
}

fn a_sorted[T](_ W, xs [][]T) [][]T {
	return xs.sorted(|x, y| id(x).len < id(y).len)
}

fn a_same[T](_ W, xs [][]T) [][]T {
	return xs.map(|x| id(x))
}

fn a_nested[T](_ W, xs [][]T) [][]string {
	return xs.map(|x| x.map(|y| both(x, y)))
}

fn a_literal[T](_ W, x T) []string {
	return [x].map(|v| kind(v))
}

fn a_literal_list[T](_ W, x T) []string {
	return [[x]].map(|v| kind(v))
}

fn a_literal_same[T](_ W, x T) []T {
	return [x, x].map(|v| id(v))
}

fn a_fixed[T](_ W, x T) []string {
	xs := [x, x]!
	return xs[..].map(|v| kind(v))
}

fn a_text[T](_ W, _ T, s string) bool {
	return s.any(|c| kind(c) == 'u8')
}

fn a_values[T](_ W, m map[string]T) []string {
	return m.values().map(|v| kind(v))
}

fn a_local[T](_ W, x T) []string {
	xs := [[x]]
	return xs.map(|v| kind(v))
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + a_map(w, [[1], [2, 3]]).str())
	println('2 ' + a_map(w, [[1.5]]).str())
	println('3 ' + a_map_method(w, [[1], [2, 3]]).str())
	println('4 ' + a_map_method(w, [[1.5]]).str())
	println('5 ' + a_map_it(w, [[1], [2, 3]]).str())
	println('6 ' + a_map_it(w, [[1.5]]).str())
	println('7 ' + a_map_plain(w, [1]).str())
	println('8 ' + a_map_plain(w, [1.5]).str())
	println('9 ' + a_filter(w, [[1], [2]]).str())
	println('10 ' + a_filter(w, [[1.5]]).str())
	println('11 ' + a_any(w, [[1]]).str())
	println('12 ' + a_any(w, [[1.5]]).str())
	println('13 ' + a_all(w, [[1]]).str())
	println('14 ' + a_all(w, [[1.5]]).str())
	println('15 ' + a_count(w, [[1]]).str())
	println('16 ' + a_count(w, [[1.5]]).str())
	println('17 ' + a_sorted(w, [[1, 2], [3]]).str())
	println('18 ' + a_same(w, [[1, 2], [3]]).str())
	println('19 ' + a_same(w, [[1.5]]).str())
	println('20 ' + a_nested(w, [[1]]).str())
	println('21 ' + a_nested(w, [[1.5]]).str())
	println('22 ' + a_literal(w, 1).str())
	println('23 ' + a_literal(w, 'a').str())
	println('24 ' + a_literal_list(w, 1).str())
	println('25 ' + a_literal_list(w, 'a').str())
	println('26 ' + a_literal_same(w, 1).str())
	println('27 ' + a_literal_same(w, 'a').str())
	println('28 ' + a_fixed(w, 1).str())
	println('29 ' + a_text(w, 1, 'ab').str())
	println('30 ' + a_values(w, {'a': 1.5}).str())
	println('31 ' + a_local(w, 1).str())
}
