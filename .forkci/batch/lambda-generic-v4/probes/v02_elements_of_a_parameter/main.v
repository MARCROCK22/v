struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}

fn (s Scale) name[U](_ U) string {
	return U.name
}

fn kind[U](_ U) string {
	return U.name
}

fn each[A, B](values []A, f fn (A) B) []B {
	mut out := []B{}
	for value in values {
		out << f(value)
	}
	return out
}

fn by_key_x[T](s Scale, ms []map[string]T) []int {
	return each(ms, |m| s.of(m['k']))
}

fn by_key_kind[T](ms []map[string]T) []string {
	return each(ms, |m| kind(m['k']))
}

fn by_index_x[T](s Scale, ms [][]T) []int {
	return each(ms, |m| s.of(m[0]))
}

fn by_index_kind[T](ms [][]T) []string {
	return each(ms, |m| kind(m[0]))
}

fn by_index_plus_x[T](s Scale, ms [][]T) []int {
	return each(ms, |m| s.of(m[0] + 1))
}

fn by_index_plus_kind[T](ms [][]T) []string {
	return each(ms, |m| kind(m[0] + 1))
}

fn length_x[T](s Scale, ms [][]T) []int {
	return each(ms, |m| s.of(m.len))
}

fn length_kind[T](ms [][]T) []string {
	return each(ms, |m| kind(m.len))
}

fn first_x[T](s Scale, ms [][]T) []int {
	return each(ms, |m| s.of(m.first()))
}

fn first_kind[T](ms [][]T) []string {
	return each(ms, |m| kind(m.first()))
}

fn by_key_or_x[T](s Scale, ms []map[string]T) []int {
	return each(ms, |m| s.of(m['k'] or { m['k'] }))
}

fn by_key_or_kind[T](ms []map[string]T) []string {
	return each(ms, |m| kind(m['k'] or { m['k'] }))
}

fn main() {
	s := Scale{5}
	println(by_key_x(s, [{
		'k': 3
	}]))
	println(by_key_kind([{
		'k': 3
	}]))
	println(by_index_x(s, [[3]]))
	println(by_index_kind([[3]]))
	println(by_index_plus_x(s, [[3]]))
	println(by_index_plus_kind([[3]]))
	println(length_x(s, [[3]]))
	println(length_kind([[3]]))
	println(first_x(s, [[3]]))
	println(first_kind([[3]]))
	println(by_key_or_x(s, [{
		'k': 3
	}]))
	println(by_key_or_kind([{
		'k': 3
	}]))
}
