import arrays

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

fn (b Box[T]) map[U](f fn (T) U) Box[U] {
	return Box[U]{f(b.v)}
}

fn (b Box[T]) filter(f fn (T) bool) bool {
	return f(b.v)
}

fn apply[A, B](xs []A, f fn (A) B) []B {
	mut out := []B{}
	for x in xs {
		out << f(x)
	}
	return out
}

fn conv[T, U](v T, f fn (T) U) U {
	return f(v)
}

fn chosen(xs []int, f fn (int) bool) int {
	return xs.filter(f).len
}

fn run(f fn () int) int {
	return f()
}

fn g_apply[T](w W, xs []T) []int {
	return apply(xs, |x| w.of(x))
}

fn g_apply_types[T](w W, xs []T) []int {
	return apply[T, int](xs, |x| w.of(x))
}

fn g_apply_same[T](w W, xs []T) []T {
	return apply(xs, |x| w.same(x))
}

fn g_apply_name[T](w W, xs []T) []string {
	return apply(xs, |x| w.name(x))
}

fn g_apply_plain[T](w W, xs []T) []int {
	return apply(xs, |x| int(x) + w.n)
}

fn g_conv_plain[T](w W, xs []T) int {
	return conv(xs, |x| x.len + w.n)
}

fn g_conv_name[T](w W, xs []T) string {
	return conv(xs, |x| w.name(x))
}

fn g_conv_map[T](w W, xs []T) []int {
	return conv(xs, |x| x.map(|y| w.of(y)))
}

fn g_conv_map_plain[T](w W, xs []T) []int {
	return conv(xs, |x| x.map(|y| int(y) + w.n))
}

fn g_box_map[T](w W, b Box[T]) int {
	return b.map(|x| w.of(x)).v
}

fn g_box_map_plain[T](w W, b Box[T]) int {
	return b.map(|x| int(x) + w.n).v
}

fn g_box_filter[T](w W, b Box[T]) bool {
	return b.filter(|x| w.of(x) > 1)
}

fn g_box_filter_plain[T](w W, b Box[T]) bool {
	return b.filter(|x| int(x) > w.n)
}

fn g_fold[T](w W, xs []T) int {
	return arrays.fold(xs, 0, |acc, x| acc + w.of(x))
}

fn g_fold_plain[T](w W, xs []T) int {
	return arrays.fold(xs, 0, |acc, x| acc + int(x))
}

fn g_concrete[T](w W, v T) int {
	return chosen([1, 2, 3], |x| w.of(x) > int(v))
}

fn g_concrete_plain[T](_ W, v T) int {
	return chosen([1, 2, 3], |x| x > int(v))
}

fn g_no_parameter[T](w W, v T) int {
	return run(|| w.of(v))
}

fn g_no_parameter_plain[T](_ W, v T) int {
	return run(|| int(v))
}

fn main() {
	w := W{1}
	println('1 ' + g_apply(w, [1, 3]).str())
	println('2 ' + g_apply(w, [1.0]).str())
	println('3 ' + g_apply_types(w, [1, 3]).str())
	println('4 ' + g_apply_types(w, [1.0]).str())
	println('5 ' + g_apply_same(w, [1, 3]).str())
	println('6 ' + g_apply_same(w, [1.5]).str())
	println('7 ' + g_apply_name(w, [1]).str())
	println('8 ' + g_apply_name(w, [1.5]).str())
	println('9 ' + g_apply_plain(w, [1, 3]).str())
	println('10 ' + g_apply_plain(w, [1.0]).str())
	println('11 ' + g_conv_plain(w, [1, 3]).str())
	println('12 ' + g_conv_plain(w, [1.0]).str())
	println('13 ' + g_conv_name(w, [1, 3]).str())
	println('14 ' + g_conv_name(w, [1.0]).str())
	println('15 ' + g_conv_map(w, [1, 3]).str())
	println('16 ' + g_conv_map(w, [1.0]).str())
	println('17 ' + g_conv_map_plain(w, [1, 3]).str())
	println('18 ' + g_conv_map_plain(w, [1.0]).str())
	println('19 ' + g_box_map(w, Box[int]{3}).str())
	println('20 ' + g_box_map(w, Box[f64]{3.0}).str())
	println('21 ' + g_box_map_plain(w, Box[int]{3}).str())
	println('22 ' + g_box_map_plain(w, Box[f64]{3.0}).str())
	println('23 ' + g_box_filter(w, Box[int]{3}).str())
	println('24 ' + g_box_filter(w, Box[f64]{1.0}).str())
	println('25 ' + g_box_filter_plain(w, Box[int]{3}).str())
	println('26 ' + g_box_filter_plain(w, Box[f64]{1.0}).str())
	println('27 ' + g_fold(w, [1, 3]).str())
	println('28 ' + g_fold(w, [1.0]).str())
	println('29 ' + g_fold_plain(w, [1, 3]).str())
	println('30 ' + g_fold_plain(w, [1.0]).str())
	println('31 ' + g_concrete(w, 1).str())
	println('32 ' + g_concrete(w, 2.0).str())
	println('33 ' + g_concrete_plain(w, 1).str())
	println('34 ' + g_concrete_plain(w, 2.0).str())
	println('35 ' + g_no_parameter(w, 1).str())
	println('36 ' + g_no_parameter(w, 2.0).str())
	println('37 ' + g_no_parameter_plain(w, 1).str())
	println('38 ' + g_no_parameter_plain(w, 2.0).str())
}
