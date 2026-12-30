type Id = int
type Ids = []int

struct W {
	n int
}

struct Holder[T] {
	list []T
}

fn (w W) name[U](_ U) string {
	return U.name
}

fn plain_name[U](_ U) string {
	return U.name
}

fn g_map[T](w W, xs []T) []string {
	return xs.map(|x| w.name(x))
}

fn g_map_it[T](w W, xs []T) []string {
	return xs.map(w.name(it))
}

fn g_map_fn[T](xs []T) []string {
	return xs.map(|x| plain_name(x))
}

fn g_map_fn_it[T](xs []T) []string {
	return xs.map(plain_name(it))
}

fn g_filter[T](w W, xs []T, want string) int {
	return xs.filter(|x| w.name(x) == want).len
}

fn g_filter_it[T](w W, xs []T, want string) int {
	return xs.filter(w.name(it) == want).len
}

fn g_sorted[T](w W, xs []T, want string) bool {
	return xs.sorted(|x, y| w.name(x) == want && y < x)[0] > xs[0]
}

fn g_nested[T](w W, xs []T, want string) bool {
	return xs.any(|x| xs.any(|y| w.name(x) == want && w.name(y) == want))
}

fn (h Holder[T]) names(w W) []string {
	return h.list.map(|x| w.name(x))
}

fn main() {
	w := W{1}
	ids := [Id(1), Id(2)]
	lists := [Ids([1])]
	println('1 ' + g_map(w, ids).str())
	println('2 ' + g_map_it(w, ids).str())
	println('3 ' + g_map_fn(ids).str())
	println('4 ' + g_map_fn_it(ids).str())
	println('5 ' + g_filter(w, ids, 'Id').str())
	println('6 ' + g_filter_it(w, ids, 'Id').str())
	println('7 ' + g_sorted(w, ids, 'Id').str())
	println('8 ' + g_nested(w, ids, 'Id').str())
	println('9 ' + Holder[Id]{ids}.names(w).str())
	println('10 ' + g_map(w, lists).str())
	println('11 ' + g_map_it(w, lists).str())
}
