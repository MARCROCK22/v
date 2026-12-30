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

interface Named {
	name string
}

struct P {
	name string
	n    int
}

fn g_names[T Named](w W, items []T) []string {
	return items.map(|x| w.name(x))
}

fn g_heavy[T Named](w W, items []T) int {
	return items.filter(|x| w.name(x) == 'P').len
}

fn g_plain[T Named](_ W, items []T) []string {
	return items.map(|x| x.name)
}

fn g_plain_filter[T Named](_ W, items []T) int {
	return items.filter(|x| x.name.len == 1).len
}

fn main() {
	w := W{1}
	ps := [P{'a', 1}]
	println('1 ' + g_names(w, ps).str())
	println('2 ' + g_heavy(w, ps).str())
	println('3 ' + g_plain(w, ps).str())
	println('4 ' + g_plain_filter(w, ps).str())
}
