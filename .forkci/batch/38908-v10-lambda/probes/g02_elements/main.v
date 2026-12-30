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

fn (w W) maybe[U](value U) ?U {
	return value
}

fn plain_of[U](value U) int {
	return int(value)
}

fn plain_name[U](_ U) string {
	return U.name
}

struct Box[T] {
	v T
}

type Num = f64 | int

fn g_strings[T](w W, names []string, v T) []string {
	return names.map(|n| w.same(n) + '${v}')
}

fn g_strings_any[T](w W, names []string, _ T) bool {
	return names.any(|n| w.name(n) == 'string')
}

fn g_arrays[T](w W, xss [][]T) []string {
	return xss.map(|xs| w.name(xs))
}

fn g_arrays_nested[T](w W, xss [][]T) []int {
	return xss.map(|xs| xs.filter(|x| w.of(x) > 1).len)
}

fn g_arrays_first[T](w W, xss [][]T) []int {
	return xss.map(|xs| w.of(xs[0]))
}

fn g_boxes[T](w W, bs []Box[T]) []int {
	return bs.map(|b| w.of(b.v))
}

fn g_box_names[T](w W, bs []Box[T]) []string {
	return bs.map(|b| w.name(b))
}

fn g_index[T](w W, xs []T) []int {
	return [0, 1].map(|i| w.of(xs[i]))
}

fn g_values[T](w W, m map[string]T) []int {
	return m.values().map(|v| w.of(v))
}

fn g_keys[T](w W, m map[string]T) []int {
	return m.keys().map(|k| w.of(m[k]))
}

fn g_key_names[T](w W, m map[string]T) []string {
	return m.keys().map(|k| w.name(k))
}

fn g_refs[T](w W, x &T) []int {
	return [x].map(|p| w.of(*p))
}

fn g_fixed[T](w W, x T) bool {
	return [x, x]!.any(|y| w.of(y) == 1)
}

fn g_sums[T](w W, xs []T) []string {
	return xs.map(|x| w.name(x))
}

fn g_literal[T](w W, x T) []int {
	return [x].map(|y| w.of(y))
}

fn g_slice[T](w W, xs []T) []int {
	return xs[1..].map(|x| w.of(x))
}

fn g_captured[T](w W, xs []T, v T) []T {
	return xs.filter(|x| w.of(x) > w.of(v))
}

fn g_in_closure[T](w W, xs []T) []int {
	f := fn [w, xs] [T]() []int {
		return xs.map(|x| w.of(x))
	}
	return f()
}

fn main() {
	w := W{1}
	one := 1
	println('1 ' + g_strings(w, ['a', 'b'], 1).str())
	println('2 ' + g_strings(w, ['a'], true).str())
	println('3 ' + g_strings_any(w, ['a'], 1).str())
	println('4 ' + g_arrays(w, [[1]]).str())
	println('5 ' + g_arrays(w, [[1.0]]).str())
	println('6 ' + g_arrays_nested(w, [[1, 2], [3]]).str())
	println('7 ' + g_arrays_nested(w, [[1.0]]).str())
	println('8 ' + g_arrays_first(w, [[1, 2], [3]]).str())
	println('9 ' + g_boxes(w, [Box[int]{1}]).str())
	println('10 ' + g_boxes(w, [Box[f64]{2.0}]).str())
	println('11 ' + g_box_names(w, [Box[int]{1}]).str())
	println('12 ' + g_box_names(w, [Box[f64]{2.0}]).str())
	println('13 ' + g_index(w, [1, 3]).str())
	println('14 ' + g_index(w, [1.0, 3.0]).str())
	println('15 ' + g_values(w, {'a': 1}).str())
	println('16 ' + g_keys(w, {'a': 1}).str())
	println('17 ' + g_key_names(w, {'a': 1}).str())
	println('18 ' + g_refs(w, &one).str())
	println('19 ' + g_fixed(w, 1).str())
	println('20 ' + g_fixed(w, 1.0).str())
	println('21 ' + g_sums(w, [Num(1), Num(2.5)]).str())
	println('22 ' + g_literal(w, 1).str())
	println('23 ' + g_slice(w, [1, 3]).str())
	println('24 ' + g_captured(w, [1, 3], 1).str())
	println('25 ' + g_in_closure(w, [1, 3]).str())
}
