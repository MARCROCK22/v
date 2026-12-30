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

fn g_map[T](w W, xs []T) []int {
	return xs.map(|x| w.of(x))
}

fn g_map_it[T](w W, xs []T) []int {
	return xs.map(w.of(it))
}

fn g_map_fn[T](w W, xs []T) []int {
	return xs.map(|x| plain_of(x))
}

fn g_map_fn_it[T](w W, xs []T) []int {
	return xs.map(plain_of(it))
}

fn g_map_name[T](w W, xs []T) []string {
	return xs.map(|x| w.name(x))
}

fn g_map_name_it[T](w W, xs []T) []string {
	return xs.map(w.name(it))
}

fn g_map_fn_name[T](w W, xs []T) []string {
	return xs.map(|x| plain_name(x))
}

fn g_map_fn_name_it[T](w W, xs []T) []string {
	return xs.map(plain_name(it))
}

fn g_map_same[T](w W, xs []T) []T {
	return xs.map(|x| w.same(x))
}

fn g_map_same_it[T](w W, xs []T) []T {
	return xs.map(w.same(it))
}

fn g_map_type[T](w W, xs []T) []int {
	return xs.map(|x| w.of[T](x))
}

fn g_map_type_it[T](w W, xs []T) []int {
	return xs.map(w.of[T](it))
}

fn g_map_infix[T](w W, xs []T) []int {
	return xs.map(|x| w.of(x + x))
}

fn g_map_infix_it[T](w W, xs []T) []int {
	return xs.map(w.of(it + it))
}

fn g_map_twice[T](w W, xs []T) []int {
	return xs.map(|x| w.of(w.same(x)))
}

fn g_map_twice_it[T](w W, xs []T) []int {
	return xs.map(w.of(w.same(it)))
}

fn g_any[T](w W, xs []T) bool {
	return xs.any(|x| w.of(x) == 3)
}

fn g_any_it[T](w W, xs []T) bool {
	return xs.any(w.of(it) == 3)
}

fn g_all[T](w W, xs []T) bool {
	return xs.all(|x| w.of(x) > 1)
}

fn g_all_it[T](w W, xs []T) bool {
	return xs.all(w.of(it) > 1)
}

fn g_filter[T](w W, xs []T) []T {
	return xs.filter(|x| w.of(x) > 1)
}

fn g_filter_it[T](w W, xs []T) []T {
	return xs.filter(w.of(it) > 1)
}

fn g_filter_name[T](w W, xs []T) []T {
	return xs.filter(|x| w.name(x) == 'int')
}

fn g_filter_name_it[T](w W, xs []T) []T {
	return xs.filter(w.name(it) == 'int')
}

fn g_count[T](w W, xs []T) int {
	return xs.count(|x| w.of(x) > 1)
}

fn g_count_it[T](w W, xs []T) int {
	return xs.count(w.of(it) > 1)
}

fn g_sorted[T](w W, xs []T) []T {
	return xs.sorted(|x, y| w.of(y) < w.of(x))
}

fn g_sort[T](w W, xs []T) []T {
	mut ys := xs.clone()
	ys.sort(|x, y| w.of(y) < w.of(x))
	return ys
}

fn g_nested[T](w W, xs []T) []T {
	return xs.filter(|x| xs.any(|y| w.of(y) > w.of(x)))
}

fn g_nested_it[T](w W, xs []T) []T {
	return xs.filter(|x| xs.any(w.of(it) > w.of(x)))
}

fn g_nested_map[T](w W, xs []T) []int {
	return xs.map(|x| xs.filter(|y| w.of(y) < w.of(x)).len)
}

fn g_chain[T](w W, xs []T) []int {
	return xs.map(|x| w.of(x)).filter(|y| w.of(y) > 1)
}

fn g_chain_it[T](w W, xs []T) []int {
	return xs.map(w.of(it)).filter(w.of(it) > 1)
}

fn g_if[T](w W, xs []T) []T {
	return xs.map(|x| if w.of(x) > 1 { w.same(x) } else { x + x })
}

fn g_if_it[T](w W, xs []T) []T {
	return xs.map(if w.of(it) > 1 { w.same(it) } else { it + it })
}

fn g_text[T](w W, xs []T) []string {
	return xs.map(|x| '${w.of(x)}')
}

fn g_text_it[T](w W, xs []T) []string {
	return xs.map('${w.of(it)}')
}

fn g_option[T](w W, xs []T) []T {
	return xs.map(|x| w.maybe(x) or { x })
}

fn g_option_it[T](w W, xs []T) []T {
	return xs.map(w.maybe(it) or { it })
}

fn g_shadow[T](w W, xs []T) []int {
	x := w.n
	ys := xs.map(|x| w.of(x))
	return ys.map(|y| y + x)
}

fn g_local[T](w W, xs []T) string {
	ys := xs.map(|x| w.same(x))
	return '${ys[0]} ${w.name(ys)}'
}

fn g_append[T](w W, xs []T) []T {
	mut ys := xs.map(|x| w.same(x))
	ys << xs[0]
	return ys
}

fn g_argument[T](w W, xs []T) string {
	return w.name(xs.map(|x| w.same(x)))
}

fn g_in_loop[T](w W, xs []T) int {
	mut n := 0
	for i in 0 .. 2 {
		n += xs.filter(|x| w.of(x) > i).len
	}
	return n
}

fn main() {
	w := W{1}
	println('1 ' + g_map(w, [1, 3, 2]).str())
	println('2 ' + g_map(w, [1.0, 3.0]).str())
	println('3 ' + g_map_it(w, [1, 3, 2]).str())
	println('4 ' + g_map_it(w, [1.0, 3.0]).str())
	println('5 ' + g_map_fn(w, [1, 3, 2]).str())
	println('6 ' + g_map_fn(w, [1.0, 3.0]).str())
	println('7 ' + g_map_fn_it(w, [1, 3, 2]).str())
	println('8 ' + g_map_fn_it(w, [1.0, 3.0]).str())
	println('9 ' + g_map_name(w, [1, 3, 2]).str())
	println('10 ' + g_map_name(w, [1.0, 3.0]).str())
	println('11 ' + g_map_name_it(w, [1, 3, 2]).str())
	println('12 ' + g_map_name_it(w, [1.0, 3.0]).str())
	println('13 ' + g_map_fn_name(w, [1, 3, 2]).str())
	println('14 ' + g_map_fn_name(w, [1.0, 3.0]).str())
	println('15 ' + g_map_fn_name_it(w, [1, 3, 2]).str())
	println('16 ' + g_map_fn_name_it(w, [1.0, 3.0]).str())
	println('17 ' + g_map_same(w, [1, 3, 2]).str())
	println('18 ' + g_map_same(w, [1.0, 3.0]).str())
	println('19 ' + g_map_same_it(w, [1, 3, 2]).str())
	println('20 ' + g_map_same_it(w, [1.0, 3.0]).str())
	println('21 ' + g_map_type(w, [1, 3, 2]).str())
	println('22 ' + g_map_type(w, [1.0, 3.0]).str())
	println('23 ' + g_map_type_it(w, [1, 3, 2]).str())
	println('24 ' + g_map_type_it(w, [1.0, 3.0]).str())
	println('25 ' + g_map_infix(w, [1, 3, 2]).str())
	println('26 ' + g_map_infix(w, [1.0, 3.0]).str())
	println('27 ' + g_map_infix_it(w, [1, 3, 2]).str())
	println('28 ' + g_map_infix_it(w, [1.0, 3.0]).str())
	println('29 ' + g_map_twice(w, [1, 3, 2]).str())
	println('30 ' + g_map_twice(w, [1.0, 3.0]).str())
	println('31 ' + g_map_twice_it(w, [1, 3, 2]).str())
	println('32 ' + g_map_twice_it(w, [1.0, 3.0]).str())
	println('33 ' + g_any(w, [1, 3, 2]).str())
	println('34 ' + g_any(w, [1.0, 3.0]).str())
	println('35 ' + g_any_it(w, [1, 3, 2]).str())
	println('36 ' + g_any_it(w, [1.0, 3.0]).str())
	println('37 ' + g_all(w, [1, 3, 2]).str())
	println('38 ' + g_all(w, [1.0, 3.0]).str())
	println('39 ' + g_all_it(w, [1, 3, 2]).str())
	println('40 ' + g_all_it(w, [1.0, 3.0]).str())
	println('41 ' + g_filter(w, [1, 3, 2]).str())
	println('42 ' + g_filter(w, [1.0, 3.0]).str())
	println('43 ' + g_filter_it(w, [1, 3, 2]).str())
	println('44 ' + g_filter_it(w, [1.0, 3.0]).str())
	println('45 ' + g_filter_name(w, [1, 3, 2]).str())
	println('46 ' + g_filter_name(w, [1.0, 3.0]).str())
	println('47 ' + g_filter_name_it(w, [1, 3, 2]).str())
	println('48 ' + g_filter_name_it(w, [1.0, 3.0]).str())
	println('49 ' + g_count(w, [1, 3, 2]).str())
	println('50 ' + g_count(w, [1.0, 3.0]).str())
	println('51 ' + g_count_it(w, [1, 3, 2]).str())
	println('52 ' + g_count_it(w, [1.0, 3.0]).str())
	println('53 ' + g_sorted(w, [1, 3, 2]).str())
	println('54 ' + g_sorted(w, [1.0, 3.0]).str())
	println('55 ' + g_sort(w, [1, 3, 2]).str())
	println('56 ' + g_sort(w, [1.0, 3.0]).str())
	println('57 ' + g_nested(w, [1, 3, 2]).str())
	println('58 ' + g_nested(w, [1.0, 3.0]).str())
	println('59 ' + g_nested_it(w, [1, 3, 2]).str())
	println('60 ' + g_nested_it(w, [1.0, 3.0]).str())
	println('61 ' + g_nested_map(w, [1, 3, 2]).str())
	println('62 ' + g_nested_map(w, [1.0, 3.0]).str())
	println('63 ' + g_chain(w, [1, 3, 2]).str())
	println('64 ' + g_chain(w, [1.0, 3.0]).str())
	println('65 ' + g_chain_it(w, [1, 3, 2]).str())
	println('66 ' + g_chain_it(w, [1.0, 3.0]).str())
	println('67 ' + g_if(w, [1, 3, 2]).str())
	println('68 ' + g_if(w, [1.0, 3.0]).str())
	println('69 ' + g_if_it(w, [1, 3, 2]).str())
	println('70 ' + g_if_it(w, [1.0, 3.0]).str())
	println('71 ' + g_text(w, [1, 3, 2]).str())
	println('72 ' + g_text(w, [1.0, 3.0]).str())
	println('73 ' + g_text_it(w, [1, 3, 2]).str())
	println('74 ' + g_text_it(w, [1.0, 3.0]).str())
	println('75 ' + g_option(w, [1, 3, 2]).str())
	println('76 ' + g_option(w, [1.0, 3.0]).str())
	println('77 ' + g_option_it(w, [1, 3, 2]).str())
	println('78 ' + g_option_it(w, [1.0, 3.0]).str())
	println('79 ' + g_shadow(w, [1, 3, 2]).str())
	println('80 ' + g_shadow(w, [1.0, 3.0]).str())
	println('81 ' + g_local(w, [1, 3, 2]).str())
	println('82 ' + g_local(w, [1.0, 3.0]).str())
	println('83 ' + g_append(w, [1, 3, 2]).str())
	println('84 ' + g_append(w, [1.0, 3.0]).str())
	println('85 ' + g_argument(w, [1, 3, 2]).str())
	println('86 ' + g_argument(w, [1.0, 3.0]).str())
	println('87 ' + g_in_loop(w, [1, 3, 2]).str())
	println('88 ' + g_in_loop(w, [1.0, 3.0]).str())
}
