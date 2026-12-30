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

type Id = int

fn m_map[T](xs []T) []string {
	return xs.map(|x| kind(x))
}

fn m_each[T](xs []T) []string {
	return each(xs, |x| kind(x))
}

fn m_select[T](x T) string {
	ch := chan T{cap: 1}
	ch <- x
	select {
		v := <-ch {
			return kind(v)
		}
	}
	return ''
}

fn two[V](v V) ?(V, int) {
	return v, 1
}

fn m_guard[T](x T) string {
	if v, _ := two(x) {
		return kind(v)
	}
	return ''
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + m_map([Id(1)]).str())
	println('2 ' + m_each([Id(1)]).str())
	println('3 ' + m_select(Id(1)).str())
	println('4 ' + m_guard(Id(1)).str())
}
