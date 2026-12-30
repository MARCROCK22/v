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

fn two[V](v V) ?([]V, int) {
	return [v], 1
}

fn three[V](v V) !(V, []V, string) {
	return v, [v], 'c'
}

fn none_of[V](_ V) ?(V, V) {
	return none
}

fn (w W) two[V](v V) ?(V, []V) {
	return v, [v]
}

fn e_two[T](_ W, x T) string {
	if v, n := two(x) {
		return kind(v) + ' ' + kind(n)
	}
	return ''
}

fn e_same[T](_ W, x T) string {
	if v, n := two(x) {
		y := id(v)
		return '${y} ${id(n)}'
	}
	return ''
}

fn e_method[T](w W, x T) string {
	if v, vs := w.two(x) {
		return w.name(v) + ' ' + w.name(vs)
	}
	return ''
}

fn e_three[T](_ W, x T) string {
	if v, vs, s := three(x) {
		return '${kind(v)} ${kind(vs)} ${kind(s)}'
	}
	return ''
}

fn e_ignored[T](_ W, x T) string {
	if _, n := two(x) {
		return kind(n)
	}
	return ''
}

fn e_else[T](_ W, x T) string {
	if v, _ := none_of(x) {
		return kind(v)
	} else {
		return 'none ' + kind(x)
	}
}

fn e_older[T](_ W, x T) string {
	v := 'a'
	mut out := ''
	if v, n := two(x) {
		out = kind(v) + ' ' + kind(n)
	}
	return out + ' ' + kind(v)
}

fn e_mut[T](_ W, x T) string {
	if mut v, _ := two(x) {
		v << x
		return '${kind(v)} ${v.len}'
	}
	return ''
}

fn e_plain[T](_ W, x T) string {
	if v, n := two(x) {
		return '${v} ${n}'
	}
	return ''
}

fn e_one[T](_ W, xs []T) string {
	if v := xs[0] {
		return kind(v)
	}
	return ''
}

fn e_no_guard[T](_ W, x T) string {
	v, n := two(x) or { return '' }
	return kind(v) + ' ' + kind(n)
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + e_two(w, 1.5).str())
	println('2 ' + e_two(w, 'a').str())
	println('3 ' + e_same(w, 1.5).str())
	println('4 ' + e_method(w, 'a').str())
	println('5 ' + e_three(w, 1.5).str())
	println('6 ' + e_ignored(w, 1.5).str())
	println('7 ' + e_else(w, 1.5).str())
	println('8 ' + e_older(w, 1.5).str())
	println('9 ' + e_mut(w, 1.5).str())
	println('10 ' + e_plain(w, 1.5).str())
	println('11 ' + e_one(w, [1.5]).str())
	println('12 ' + e_no_guard(w, 1.5).str())
}
