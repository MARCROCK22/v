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

type Value = int | string

fn g_double[T](xs []T) []T {
	return xs.map(|x| x + x)
}

fn g_above[T](xs []T, v T) []T {
	return xs.filter(|x| x > v)
}

fn g_has[T](xs []T, v T) bool {
	return xs.any(|x| x == v)
}

fn g_every[T](xs []T, v T) bool {
	return xs.all(|x| x != v)
}

fn g_counted[T](xs []T, v T) int {
	return xs.count(|x| x < v)
}

fn g_down[T](xs []T) []T {
	return xs.sorted(|x, y| y < x)
}

fn g_down_in_place[T](xs []T) []T {
	mut ys := xs.clone()
	ys.sort(|x, y| y < x)
	return ys
}

fn g_texts[T](xs []T) []string {
	return xs.map(|x| '<${x}>')
}

fn g_strs[T](xs []T) []string {
	return xs.map(|x| x.str())
}

fn g_fields[T](bs []Box[T]) []T {
	return bs.map(|b| b.v)
}

fn g_lens[T](xss [][]T) []int {
	return xss.map(|xs| xs.len)
}

fn g_firsts[T](xss [][]T) []T {
	return xss.map(|xs| xs[0])
}

fn g_nested[T](xss [][]T, v T) [][]T {
	return xss.map(|xs| xs.filter(|x| x != v))
}

fn g_pick[T](xs []T, v T) []T {
	return xs.map(|x| if x == v { v } else { xs[0] })
}

fn g_inside[T](xs []T, ys []T) []T {
	return xs.filter(|x| x in ys)
}

fn g_cast[T](xs []T) []int {
	return xs.map(|x| int(x))
}

fn g_local[T](xs []T) T {
	ys := xs.map(|x| x)
	return ys[0]
}

fn g_kinds[T](xs []T) []string {
	return xs.map(|x| typeof(x).name)
}

fn g_names[T](names []string, v T) []string {
	return names.filter(|n| n.len > 1).map(|n| n.to_upper() + '${v}')
}

fn g_unused[T](xs []T) []int {
	return xs.map(|_| 1)
}

fn g_shadow[T](xs []T) []T {
	x := 1
	return xs.map(|x| x)[..x]
}

fn g_keys[T](m map[string]T) []T {
	return m.keys().map(|k| m[k])
}

fn g_text[T](xs []T) string {
	return xs.map(|x| '${x}').join(',')
}

fn g_outer[T](xs []T) [][]T {
	return xs.map(|x| xs.map(|y| x + y))
}

fn g_sum_kinds[T](xs []T) []bool {
	return xs.map(|x| x is string)
}

fn g_matched[T](xs []T) []int {
	return xs.map(|x| match x {
		int { x }
		string { x.len }
	})
}

fn main() {
	println('1 ' + g_double([1, 3]).str())
	println('2 ' + g_double([1.5]).str())
	println('3 ' + g_double(['a']).str())
	println('4 ' + g_above([1, 3], 1).str())
	println('5 ' + g_above(['a', 'b'], 'a').str())
	println('6 ' + g_has([1, 3], 3).str())
	println('7 ' + g_has(['a'], 'b').str())
	println('8 ' + g_every([1, 3], 3).str())
	println('9 ' + g_counted([1, 3], 3).str())
	println('10 ' + g_down([1, 3, 2]).str())
	println('11 ' + g_down(['a', 'b']).str())
	println('12 ' + g_down_in_place([1, 3, 2]).str())
	println('13 ' + g_texts([1, 3]).str())
	println('14 ' + g_texts([true]).str())
	println('15 ' + g_strs([1, 3]).str())
	println('16 ' + g_strs([1.5]).str())
	println('17 ' + g_fields([Box[int]{1}]).str())
	println('18 ' + g_fields([Box[string]{'q'}]).str())
	println('19 ' + g_lens([[1], [2, 3]]).str())
	println('20 ' + g_firsts([[1], [2, 3]]).str())
	println('21 ' + g_firsts([['a']]).str())
	println('22 ' + g_nested([[1], [2, 3]], 2).str())
	println('23 ' + g_pick([1, 3, 2], 2).str())
	println('24 ' + g_inside([1, 3], [3]).str())
	println('25 ' + g_inside(['a'], ['a']).str())
	println('26 ' + g_cast([1.5, 2.5]).str())
	println('27 ' + g_local([1, 3]).str())
	println('28 ' + g_local(['a']).str())
	println('29 ' + g_kinds([1]).str())
	println('30 ' + g_kinds(['a']).str())
	println('31 ' + g_names(['a', 'bc'], 1).str())
	println('32 ' + g_unused([1, 3]).str())
	println('33 ' + g_shadow([4, 5]).str())
	println('34 ' + g_keys({'a': 1}).str())
	println('35 ' + g_text([1, 2]).str())
	println('36 ' + g_outer([1, 2]).str())
	println('37 ' + g_sum_kinds([Value(1), Value('a')]).str())
	println('38 ' + g_matched([Value(1), Value('abc')]).str())
}
